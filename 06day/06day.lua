local input = require("lib.input")
local Graph = require("lib.graph")

local lines = input.lines("06day/real.txt")

local connections = {}
for _, line in ipairs(lines) do
   local node = string.match(line, "^(%d+)-")
   for connection in string.gmatch(line, "[-,](%d+)") do
      table.insert(connections, { node, connection })
   end
end

local g = Graph.new()
g:fromConnections(connections)

local function bfs(graph, start)
   local queue = { start }
   local visited = { [start] = true }
   local distance = { [start] = 0 } -- optional distance
   local front = 1

   while front <= #queue do
      local current = queue[front]
      front = front + 1

      -- visit neighbors
      local n = graph.nodes[current].neighbors
      while n do
         local neighbor = n.to
         if not visited[neighbor] then
            visited[neighbor] = true
            distance[neighbor] = distance[current] + 1
            table.insert(queue, neighbor)
         end
         n = n.next
      end
   end

   return distance
end

-- find the keys/coners
local keys = {}
local corners = {}
for key, _ in pairs(g.nodes) do
   table.insert(keys, key)
   local n = g:getNeighbors(key)
   if #n == 2 then
      table.insert(corners, key)
   end
end

-- find the vertex that has equal distance to the four corners
-- for _, k in ipairs(keys) do
--    local distances = bfs(g, k)
--    local c1 = distances[corners[1]]
--    local c2 = distances[corners[2]]
--    local c3 = distances[corners[3]]
--    local c4 = distances[corners[4]]
--    if c1 == c2 and c1 == c3 and c1 == c4 then
--       print("Part 1 = " .. k)
--    end
-- end

-- Part 2
local function manhattan_circle(center_x, center_y, distance)
   local points = {}

   for dx = -distance, distance do
      local dy = distance - math.abs(dx)
      table.insert(points, { center_x + dx, center_y + dy })
      if dy ~= 0 then
         table.insert(points, { center_x + dx, center_y - dy })
      end
   end

   return points
end

local function get_matches(t1, t2)
   local lookup = {}
   local matches = {}

   for _, pos in ipairs(t1) do
      local key = pos[1] .. "," .. pos[2]
      lookup[key] = true
   end

   for _, pos in ipairs(t2) do
      local key = pos[1] .. "," .. pos[2]
      if lookup[key] then
         table.insert(matches, pos)
      end
   end

   return matches
end

local distances = bfs(g, "2026")

local d1 = distances["1"]
local d2 = distances["2"]
local d3 = distances["3"]

local c1 = manhattan_circle(47, 30, d1)
local c2 = manhattan_circle(29, 59, d2)
local c3 = manhattan_circle(56, 35, d3)

local m12 = get_matches(c1, c2)
local m23 = get_matches(c2, c3)
local m123 = get_matches(m12, m23)

print(#m123)
print(m123[1][1], m123[1][2])
print(m123[2][1], m123[2][2])
