#!/usr/bin/env python3
import re
import subprocess
import shutil
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / 'code' / 'zero_dce.cpp'
REPORT = ROOT / 'zero_dce_prj' / 'solution1' / 'syn' / 'report' / 'csynth.rpt'
BACKUP = ROOT / 'code' / 'zero_dce.cpp.autobak'
LOG = ROOT / 'scripts' / 'auto_tune_log.txt'

shutil.copy2(SRC, BACKUP)

# helpers to parse report
int_re = re.compile(r"([0-9]+)\s*\(")
perc_re = re.compile(r"\(([0-9]+)%\)")


def read_summary():
    if not REPORT.exists():
        return None
    lines = REPORT.read_text().splitlines()
    # search for line containing 'zero_dce_accel' anywhere
    for ln in lines:
        if 'zero_dce_accel' in ln:
            nums = int_re.findall(ln)
            percs = perc_re.findall(ln)
            if len(nums) >= 4:
                bram, dsp, ff, lut = map(int, nums[:4])
                percs = list(map(int, percs[:4])) if len(percs) >= 4 else [0,0,0,0]
                return {'bram':bram,'dsp':dsp,'ff':ff,'lut':lut,'p_bram':percs[0],'p_dsp':percs[1],'p_ff':percs[2],'p_lut':percs[3]}
    # fallback: try lines 18-22
    if len(lines) >= 22:
        for ln in lines[17:22]:
            if 'zero_dce_accel' in ln:
                nums = int_re.findall(ln)
                percs = perc_re.findall(ln) 
                if len(nums) >= 4:
                    bram, dsp, ff, lut = map(int, nums[:4])
                    percs = list(map(int, percs[:4])) if len(percs) >= 4 else [0,0,0,0]
                    return {'bram':bram,'dsp':dsp,'ff':ff,'lut':lut,'p_bram':percs[0],'p_dsp':percs[1],'p_ff':percs[2],'p_lut':percs[3]}
    return None


def find_pragmas(text):
    # return list of dicts: {'line':i,'type':type,'full':line,'num':int,'span':(s,e)}
    pragmas = []
    lines = text.splitlines()
    for i,l in enumerate(lines):
        # UNROLL factor
        m = re.search(r"(#pragma\s+HLS\s+UNROLL\s+factor\s*=\s*)(\d+)", l)
        if m:
            pragmas.append({'line':i,'kind':'UNROLL','prefix':m.group(1),'num':int(m.group(2)),'line_text':l,'span':m.span(2)})
            continue
        # ARRAY_PARTITION ... factor
        m = re.search(r"(#pragma\s+HLS\s+ARRAY_PARTITION[^\n]*factor\s*=\s*)(\d+)", l)
        if m:
            pragmas.append({'line':i,'kind':'ARRAY_PARTITION','prefix':m.group(1),'num':int(m.group(2)),'line_text':l,'span':m.span(2)})
            continue
        # PIPELINE II = N
        m = re.search(r"(#pragma\s+HLS\s+PIPELINE\s+II\s*=\s*)(\d+)", l)
        if m:
            pragmas.append({'line':i,'kind':'PIPELINE','prefix':m.group(1),'num':int(m.group(2)),'line_text':l,'span':m.span(2)})
            continue
    return pragmas


def generate_candidates(kind, cur):
    cands = set()
    if kind in ('UNROLL','ARRAY_PARTITION'):
        if cur <= 1:
            cands.update([2,4])
        else:
            cands.update([max(1, cur//2), min(32, cur*2)])
    elif kind == 'PIPELINE':
        if cur != 1:
            cands.add(1)
        else:
            cands.add(2)
    # filter
    cands = [c for c in sorted(cands) if c != cur and c >= 1 and c <= 128]
    return cands


# read source
src_text = SRC.read_text()
prags = find_pragmas(src_text)
print(f"Found {len(prags)} candidate pragmas to try.")

baseline = read_summary()
if baseline is None:
    print('No csynth.rpt summary found. Please run initial HLS to generate baseline report.')
    exit(1)

print('Baseline metrics:', baseline)

log = []
lines = src_text.splitlines()

# iterate pragmas sequentially
for idx,p in enumerate(prags):
    line_no = p['line']
    kind = p['kind']
    cur = p['num']
    cands = generate_candidates(kind, cur)
    print(f"[{idx+1}/{len(prags)}] Line {line_no+1}: {kind} current={cur} candidates={cands}")

    if not cands:
        continue

    accepted = False
    for cand in cands:
        # modify one line
        orig_line = lines[line_no]
        s,e = p['span']
        # replace only the numeric substring occurrence in that line
        new_line = orig_line[:s] + str(cand) + orig_line[e:]
        lines[line_no] = new_line
        SRC.write_text('\n'.join(lines))

        print(f"  Trying candidate {cand} -> running HLS...")
        t0 = time.time()
        # run HLS
        r = subprocess.run(["vitis_hls","run_hls.tcl"], cwd=str(ROOT))
        took = time.time() - t0
        print(f"    HLS finished (rc={r.returncode}) in {took:.1f}s")

        if r.returncode != 0:
            print("    HLS failed; reverting and trying next candidate.")
            lines[line_no] = orig_line
            SRC.write_text('\n'.join(lines))
            continue

        new = read_summary()
        if new is None:
            print('    Could not read new report; reverting.')
            lines[line_no] = orig_line
            SRC.write_text('\n'.join(lines))
            continue

        # compare
        kept = False
        # reject if LUT increased
        if new['lut'] > baseline['lut']:
            kept = False
        else:
            # ensure percents <= 100
            if max(new['p_bram'], new['p_dsp'], new['p_ff'], new['p_lut']) > 100:
                kept = False
            else:
                if new['lut'] < baseline['lut']:
                    kept = True
                elif new['lut'] == baseline['lut']:
                    # if LUT unchanged but any other resource decreased -> accept
                    other_decreased = (new['bram'] < baseline['bram']) or (new['dsp'] < baseline['dsp']) or (new['ff'] < baseline['ff'])
                    if other_decreased:
                        kept = True
        if kept:
            print(f"    Candidate {cand} accepted. Updating baseline.")
            baseline = new
            accepted = True
            log.append({'pragma_idx':idx,'line':line_no+1,'kind':kind,'old':cur,'new':cand,'result':'accepted','metrics':new})
            # update p['num'] and span for potential further changes
            p['num'] = cand
            # recompute span positions in line
            # simple approach: find the first occurrence of digits in line with prefix
            m = re.search(r"(\d+)", lines[line_no])
            if m:
                p['span'] = m.span(1)
            break
        else:
            print(f"    Candidate {cand} rejected; reverting.")
            lines[line_no] = orig_line
            SRC.write_text('\n'.join(lines))
            log.append({'pragma_idx':idx,'line':line_no+1,'kind':kind,'old':cur,'new':cand,'result':'rejected','metrics':new})
    if not accepted:
        print(f"  No candidate accepted for pragma at line {line_no+1}.")

# write final log
Path(LOG).write_text('\n'.join([str(x) for x in log]))
print('Done. Log written to', LOG)

# restore backup is available at BACKUP if needed
print('Backup retained at', BACKUP)
