local input = require("lib.input")
local Counter = require("lib.counter")

local lines = input.lines("01day/real.txt")

local ids = {}
for _, line in ipairs(lines) do
   ids[#ids + 1] = tonumber(line)
end

-- Part 1
-- breaking out my counter module

local c = Counter.new(ids)
local top3 = c:most_common(3)
local product = top3[1][1] * top3[2][1] * top3[3][1]
print("Part 1 = " .. product)

-- Part 2
-- my counter doesn't have a least common...
local all = c:most_common(nil)
local n = #all
product = all[n][1] * all[n - 1][1] * all[n - 2][1]
print("Part 2 = " .. product)
