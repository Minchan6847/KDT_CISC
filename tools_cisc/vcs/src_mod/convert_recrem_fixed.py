from pathlib import Path

FILES = [
    "saed32nm.v",
    "saed32nm_hvt.v",
    "saed32nm_lvt.v",
]

def split_args(s: str):
    args = []
    cur = []
    depth = 0
    for ch in s:
        if ch == ',' and depth == 0:
            args.append(''.join(cur).strip())
            cur = []
            continue
        if ch == '(':
            depth += 1
        elif ch == ')':
            depth -= 1
        cur.append(ch)
    if cur:
        args.append(''.join(cur).strip())
    return args

def parse_tcheck_line(line: str, keyword: str):
    """
    Parse a single line like:
      $recovery(posedge RSTB , posedge CLK , trecovery , notifier);
    Return dict or None
    """
    stripped = line.strip()
    prefix = f"${keyword}"
    if not stripped.startswith(prefix):
        return None
    if not stripped.endswith(";"):
        return None

    lpar = stripped.find("(")
    rpar = stripped.rfind(")")
    if lpar < 0 or rpar < 0 or rpar < lpar:
        return None

    inside = stripped[lpar + 1:rpar]
    args = split_args(inside)

    # Expect 4 args for SAED style recovery/removal:
    # event1, event2, limit, notifier
    if len(args) != 4:
        return None

    indent = line[:len(line) - len(line.lstrip())]
    return {
        "indent": indent,
        "args": args,
        "raw": line,
    }

def convert_file(path_str: str):
    path = Path(path_str)
    text = path.read_text(encoding="utf-8", errors="ignore")
    lines = text.splitlines(keepends=True)

    out = []
    i = 0
    converted = 0
    skipped_mismatch = 0

    while i < len(lines):
        rec = parse_tcheck_line(lines[i], "recovery")
        if rec and i + 1 < len(lines):
            rem = parse_tcheck_line(lines[i + 1], "removal")
            if rem:
                rec_a = rec["args"]
                rem_a = rem["args"]

                # event1/event2/notifier must match
                same_events = (rec_a[0] == rem_a[0] and rec_a[1] == rem_a[1])
                same_notifier = (rec_a[3] == rem_a[3])

                if same_events and same_notifier:
                    new_line = (
                        f'{rec["indent"]}$recrem('
                        f'{rec_a[0]}, {rec_a[1]}, {rec_a[2]}, {rem_a[2]}, {rec_a[3]});\n'
                    )
                    out.append(new_line)
                    converted += 1
                    i += 2
                    continue
                else:
                    skipped_mismatch += 1

        out.append(lines[i])
        i += 1

    out_text = ''.join(out)
    out_path = path.with_name(path.stem + "_recrem_fixed" + path.suffix)
    out_path.write_text(out_text, encoding="utf-8")

    print(f"[DONE] {path.name} -> {out_path.name}")
    print(f"       converted pairs       : {converted}")
    print(f"       skipped mismatched    : {skipped_mismatch}")

def main():
    for f in FILES:
        if Path(f).exists():
            convert_file(f)
        else:
            print(f"[SKIP] not found: {f}")

if __name__ == "__main__":
    main()
