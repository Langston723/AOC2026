local input = require("lib.input")
local instructions = input.read("02day/real.txt")

local pattern = { "r", "o", "y", "g", "b", "v" }

local index = 2 -- this feels wrong

local function next_val()
   local value = pattern[index]
   index = index % #pattern + 1
   return value
end

local distance = 0
for char in instructions:gmatch(".") do
   local current = next_val()
   distance = distance + 1

   while current ~= char do
      current = next_val()
      distance = distance + 1
   end
end

print("Part 1 = " .. distance)
