local input = require("lib.input")
local Graph = require("lib.graph")

local lines = input.lines("06day/example.txt")

local connections = {}
for _, line in ipairs(lines) do
   local node = string.match(line, "^(%d+)-")
   for connection in string.gmatch(line, "[-,](%d+)") do
      table.insert(connections, { node, connection })
   end
end

--[[
local connections = {
   { 7, 8 },
   { 6, 9 },
   { 6, 8 },
   { 1, 4 },
   { 1, 6 },
   { 5, 7 },
   { 5, 6 },
   { 5, 2 },
   { 9, 2 },
   { 9, 4 },
   { 3, 1 },
   { 8, 3 },
}
--]]

local g = Graph.new()
g:fromConnections(connections)

g:print()

-- TODO: then run a BFS on every single vertex? the shortest max depth is the center?
