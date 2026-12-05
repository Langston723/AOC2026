local operations = {
   oct = function(n)
      return tonumber(string.format("%o", n))
   end,

   bksp = function(n)
      return n > 10 and n // 10 or 0
   end,

   ["1->9"] = function(n)
      local s = tostring(n)
      return tonumber(s:gsub("1", "9"), 10)
   end,

   ["/2"] = function(n)
      return n // 2
   end,

   ["*9"] = function(n)
      return 9 * n
   end,

   ["9"] = function(n)
      local s = tostring(n)
      return tonumber(s == "0" and "9" or s .. "9")
   end,
}

return operations
