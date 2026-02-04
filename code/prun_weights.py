import re

THRESHOLD = 0.015625  # 2 LSB for ap_fixed<8,1>

pattern = re.compile(r"fixed_t\(([-+0-9.eE]+)\)")

cnt = {
    "total": 0,
    "pruned": 0,
}

def prune_value(v):
    return 0.0 if abs(v) < THRESHOLD else v

with open("weights_fixed.h", "r") as f:
    lines = f.readlines()

out_lines = []

for line in lines:
    def repl(match):
        v = float(match.group(1))
        cnt["total"] += 1
        v2 = prune_value(v)
        if v2 == 0.0 and v != 0.0:
            cnt["pruned"] += 1
        return f"fixed_t({v2:.8f})"

    out_lines.append(pattern.sub(repl, line))

with open("weights_fixed_pruned.h", "w") as f:
    f.writelines(out_lines)

print(f"Total weights : {cnt['total']}")
print(f"Pruned to zero: {cnt['pruned']}")
print(f"Pruning ratio : {cnt['pruned'] / cnt['total']:.2%}")
