local buttons = require("05day/real_ops")

local function bfs(keys, start)
   local queue = { start }
   local visited = { [start] = true }
   local front = 1

   while front <= #queue do
      local val = queue[front]
      front = front + 1

      -- press all the buttons
      for _, k in ipairs(keys) do
         local new_val = buttons[k](val)
         if not visited[new_val] and new_val <= 9999 then
            visited[new_val] = true
            table.insert(queue, new_val)
         end
      end
   end

   return visited
end

-- collect keys
local keys = {}
for k in pairs(buttons) do
   keys[#keys + 1] = k
end

local seen = bfs(keys, 0)

local sum = 0
for k in pairs(seen) do
   sum = sum + tonumber(k)
end

print("Part 2 = " .. sum)
