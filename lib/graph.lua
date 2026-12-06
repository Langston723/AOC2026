-- Neighbor node (linked list)
local function Neighbor(to)
   return {
      to = to,
      next = nil,
   }
end

-- Graph node
local function GraphNode(id)
   return {
      id = id,
      neighbors = nil, -- head of linked list of neighbors
   }
end

local Graph = {}
Graph.__index = Graph

function Graph.new()
   return setmetatable({
      nodes = {}, -- id → GraphNode
   }, Graph)
end

function Graph:addNode(id)
   if not self.nodes[id] then
      self.nodes[id] = GraphNode(id)
   end
   return self.nodes[id]
end

-- Add an undirected edge
function Graph:addEdge(a, b)
   if a == b then
      return
   end -- ignore self-loops if you want

   local nodeA = self:addNode(a)
   local nodeB = self:addNode(b)

   -- Add b to a's neighbor list
   local n1 = Neighbor(b)
   n1.next = nodeA.neighbors
   nodeA.neighbors = n1

   -- Add a to b's neighbor list
   local n2 = Neighbor(a)
   n2.next = nodeB.neighbors
   nodeB.neighbors = n2
end

-- Build the whole graph from a list of connections
-- connections = { {"A","B"}, {"A","C"}, {"B","D"}, ... }
function Graph:fromConnections(connections)
   for _, conn in ipairs(connections) do
      self:addEdge(conn[1], conn[2])
   end
   return self
end

-- Print the graph
function Graph:print()
   for id, node in pairs(self.nodes) do
      local parts = {}
      local n = node.neighbors
      while n do
         table.insert(parts, tostring(n.to))
         n = n.next
      end
      print(id .. " → " .. table.concat(parts, ", "))
   end
end

-- Get neighbors as a plain Lua table
function Graph:getNeighbors(id)
   local result = {}
   local node = self.nodes[id]
   if not node then
      return result
   end

   local n = node.neighbors
   while n do
      table.insert(result, n.to)
      n = n.next
   end
   return result
end

return Graph
