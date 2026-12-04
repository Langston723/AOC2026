local input = require("lib.input")
local lines = input.lines("04day/real.txt")

local function is_valid(barcode, n)
   for i = 1, n do
      local curr
      for j = i, #barcode, n do
         local char = barcode:sub(j, j)
         if char ~= "?" then
            if curr ~= nil and char ~= curr then
               return false
            end
            curr = char
         end
      end
   end
   return true
end

local count = 0
for _, barcode in ipairs(lines) do
   for n = 1, #barcode do
      if is_valid(barcode, n) then
         count = count + n
         break
      end
   end
end

print("Part 1 = " .. count)
