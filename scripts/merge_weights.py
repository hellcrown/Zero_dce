import re
import os

def parse_array(name, content):
    # Escape brackets in the regex
    pattern = r"const fixed_t " + name + r"\[(\d+)\] = \{(.*?)\};"
    match = re.search(pattern, content, re.DOTALL)
    if not match:
        print(f"Warning: Regex failed for {name}")
        return None, None
    size = int(match.group(1))
    data = match.group(2).strip()
    return size, data

def main():
    path = "/home/mingya/zero_dce/code/weights_fixed.h"
    with open(path, "r") as f:
        content = f.read()

    # Groups
    enc_layers = [2, 3, 4]
    dec_layers = [5, 6]
    
    # Output file
    out_path = "/home/mingya/zero_dce/code/weights_unified.h"
    with open(out_path, "w") as out:
        out.write("#ifndef WEIGHTS_UNIFIED_H\n")
        out.write("#define WEIGHTS_UNIFIED_H\n")
        out.write('#include "ap_fixed.h"\n')
        out.write("typedef ap_fixed<8, 1> fixed_t_uni;\n\n")

        # Helper to write merged array
        def write_merged(suffix, layers, out_name):
            total_data = []
            total_size = 0
            for l in layers:
                name = f"e_conv{l}_{suffix}"
                size, data = parse_array(name, content)
                if size is None:
                    print(f"Error: Could not find {name}")
                    return
                total_data.append(data)
                total_size += size
            
            out.write(f"const fixed_t_uni {out_name}[{total_size}] = {{\n")
            out.write(",\n".join(total_data))
            out.write("\n};\n\n")

        write_merged("depth_w", enc_layers, "enc_depth_w")
        write_merged("depth_b", enc_layers, "enc_depth_b")
        write_merged("point_w", enc_layers, "enc_point_w")
        write_merged("point_b", enc_layers, "enc_point_b")

        write_merged("depth_w", dec_layers, "dec_depth_w")
        write_merged("depth_b", dec_layers, "dec_depth_b")
        write_merged("point_w", dec_layers, "dec_point_w")
        write_merged("point_b", dec_layers, "dec_point_b")
        
        out.write("#endif\n")

if __name__ == "__main__":
    main()
