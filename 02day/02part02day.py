from collections import Counter
from pathlib import Path

def read_lines(path: Path):
    return path.read_text(encoding="utf-8").strip()

example = Path(r"02day/example.txt")
real = Path(r"02day/real.txt")

real_input = list(read_lines(real))

c = Counter(real_input)

pattern = ("r", "o", "y", "g", "b", "v")
distance = 0
curr = "r"
while +c:
    for i in range(6):
        best = pattern[(pattern.index(curr) - i)]
        if c[best]:
            distance += (6 - i)
            curr = best
            c[best] -= 1
            break

print(f"Part 2 (in Python) is {distance}")
