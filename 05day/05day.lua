local input = require("lib.input")

local ops = {
   oct = function(n)
      return tonumber(string.format("%o", n))
   end,

   bksp = function(n)
      return n > 10 and n // 10 or 0
   end,

   ["->"] = function(a, b, n)
      local s = tostring(n)
      return tonumber(s:gsub("a", "b"), 10)
   end,

   ["/"] = function(a, n)
      return n // a
   end,

   ["*"] = function(a, n)
      return a * n
   end,

   [""] = function(a, n)
      local s2, s1 = tostring(a), tostring(n)
      return tonumber(s1 == "0" and s2 or s1 .. s2)
   end,
}

local line = input.read("05day/example.txt")
local buttons = {}
for button in string.gmatch(line, "%[(.-)%]") do
   buttons[#buttons + 1] = button
end

local val = 0
val = ops[""](9, val)
val = ops["oct"](val)
val = ops["bksp"](val)
print(val)
