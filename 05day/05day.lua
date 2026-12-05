local function perm_rep_gen(pool, length, current)
   current = current or {}

   if #current == length then
      local copy = { table.unpack(current) }
      coroutine.yield(copy)
      return
   end

   for i = 1, #pool do
      table.insert(current, pool[i])
      perm_rep_gen(pool, length, current)
      table.remove(current) -- backtrack
   end
end

function permutations_with_repetition(pool, length)
   return coroutine.wrap(function()
      perm_rep_gen(pool, length)
   end)
end

-- Part 1

local buttons = require("05day/real_ops")

-- collect keys
local keys = {}
for k in pairs(buttons) do
   keys[#keys + 1] = k
end

local seen = {} -- level, val
for perm in permutations_with_repetition(keys, 3) do
   local val = 0
   for _, k in ipairs(perm) do
      val = buttons[k](val)
   end
   seen[val] = true
end

local sum = 0
for k in pairs(seen) do
   sum = sum + tonumber(k)
end

print("Part 1 = " .. sum)
