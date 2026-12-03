import re
import sys

src = sys.argv[1]
dst = sys.argv[2]

with open(src, "r", encoding="utf-8", errors="replace") as f:
    s = f.read()

s = re.sub(r"^#define __FB_STATIC_ASSERT.*", "#define __FB_STATIC_ASSERT(x)", s, flags=re.M)
s = re.sub(
    r'\(\s*double\s+([A-Za-z0-9_$]+)\s*\)\s*\{[^{}]*?"st"\s*\)\s*;[^{}]*?\}',
    lambda m: f"( double {m.group(1)} ) {{ return (int64)({m.group(1)}); }}",
    s,
)

with open(dst, "w", encoding="utf-8") as f:
    f.write(s)
