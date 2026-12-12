import math

seed = "abcde"
password_start = 60
password_length = 8
length = password_start + password_length

n = 1
s = seed
while len(s) <= length:
    nth = s[n-1:n+n-1]
    tail = nth[::-1]
    s = s + tail
    n += 1

pattern = s[password_start-1:length-1]

# Part 2
seed_len = len(seed)
password_start = 100000000000000 + password_start
result = []
for i in range(password_start - 1, password_start + password_length - 1):
    while i >= seed_len:
        n = (1 + math.isqrt( 8 * ( i - seed_len ) + 1 )) // 2
        k = i - seed_len - n * (n - 1) // 2
        j = 2 * n - 2 - k
        i = j
    result.append(seed[i])

print("".join(result))
