from pathlib import Path
from functools import lru_cache

def read_lines(path: Path) -> list[str]:
    return path.read_text(encoding="utf-8").splitlines()

def add_coords(a, b):
    return tuple(i + j for i, j in zip(a, b))

def between_coords(a, b):
    return tuple((i + j) // 2 for i, j in zip(a, b))

example = Path(r"C:\Users\j20178\PycharmProjects\AOC2026\07day\real.txt")
lines = read_lines(example)

instructions = {}
for line in lines:
    line = line.split()
    key = line[0]
    if "at" in line:
        pos = tuple(int(num) for num in line[-1].split(","))
        instructions[key] = ("at", pos)
    elif "from" in line:
        ref = line[-1]
        dif = tuple(int(num) for num in line[2].split(","))
        instructions[key] = ("from", ref, dif)
    elif "between" in line:
        ref1 = line[-1]
        ref2 = line[-3]
        instructions[key] = ("between", ref1, ref2)


@lru_cache()  # how fast is it without?
def get_coords(_id):
    operation, *values = instructions[_id]
    if operation == "at":
        return values[0]
    elif operation == "from":
        return add_coords(get_coords(values[0]), values[1])
    elif operation == "between":
        return between_coords(get_coords(values[0]), get_coords(values[1]))
    else:
        raise ValueError

print(get_coords("SHOVEL"))

# X is between JSVPTW and SSWTFD
