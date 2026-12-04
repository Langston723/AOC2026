local input = require("lib.input")
local lines = input.lines("04day/example.txt")

local function prefix_pattern(head, tail)
   local p = ""
   for i = #tail, 1, -1 do
      p = "(" .. tail:sub(i, i) .. p .. ")"
   end
   return head .. p
end

local function is_valid(pattern, barcode)
   -- first letter req, rest opt
   local head, tail = pattern:sub(1, 1), pattern:sub(2)
   print(head, tail)
   pattern = prefix_pattern(head, tail)

   local start = 1
   while start < #barcode do
      local i, j, val = barcode:find(pattern, start)
      print(i, j, val)
      if i ~= start then
         return false
      end
      start = j + 1
   end
   return true
end

local id = "rgbrgbrgbr"
local pat = "rgb"

print(is_valid(pat, id))
