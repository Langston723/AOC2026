local input = require("lib.input")
local tools = require("lib.matrix")
local lines = input.lines("09day/example.txt")

-- pipes and their cost
local pipes = {
   ["|"] = { { 1, 0 }, { -1, 0 } },
   ["-"] = { { 0, 1 }, { 0, -1 } },
   ["F"] = { { 1, 0 }, { 0, 1 } },
   ["7"] = { { 1, 0 }, { 0, -1 } },
   ["L"] = { { -1, 0 }, { 0, 1 } },
   ["J"] = { { -1, 0 }, { 0, -1 } },
}

local blocked = {
   ["-"] = { { 1, 0 }, { -1, 0 } },
   ["|"] = { { 0, 1 }, { 0, -1 } },
   ["F"] = { { -1, 0 }, { 0, -1 } },
   ["7"] = { { -1, 0 }, { 0, 1 } },
   ["L"] = { { 1, 0 }, { 0, -1 } },
   ["J"] = { { 1, 0 }, { 0, 1 } },
}

local costs = {
   ["|"] = 2,
   ["-"] = 3,
   ["F"] = 5,
   ["7"] = 7,
   ["L"] = 11,
   ["J"] = 13,
}

-- checks if a neighbor leads back to source
local function is_match(key, from, to)
   local dirs = pipes[key]
   -- stylua: ignore
   if dirs and (
      ((from[1] + dirs[1][1]) == to[1] and (from[2] + dirs[1][2]) == to[2]) or
      ((from[1] + dirs[2][1]) == to[1] and (from[2] + dirs[2][2]) == to[2])
   ) then
      return true
   end
   return false
end

-- checks if two dr,dc pairs match
local function same_dir(a, b)
   return a[1] == b[1] and a[2] == b[2]
end

-- flip
local function opposite(dir)
   return { -dir[1], -dir[2] }
end

-- get pipe type from two dr, dc pairs
local function get_pipe_from_two(a, b, flip)
   ref = flip and blocked or pipes

   for key, pipe in pairs(ref) do
      if
         (same_dir(pipe[1], a) and same_dir(pipe[2], b))
         or (same_dir(pipe[1], b) and same_dir(pipe[2], a))
      then
         return key
      end
   end
   return nil
end

-- get dr, dc pair from two positions
local function get_dir(current, neighbor)
   local dr = neighbor[1] - current[1]
   local dc = neighbor[2] - current[2]
   return { dr, dc }
end

-- create the grid
local grid = {}
for _, line in ipairs(lines) do
   local row = {}
   for char in string.gmatch(line, ".") do
      row[#row + 1] = char
   end
   grid[#grid + 1] = row
end

local rows = #grid
local cols = #grid[1]

-- corners first
grid[1][1] = "F"
grid[1][cols] = "7"
grid[rows][1] = "L"
grid[rows][cols] = "J"

local is_changed = true
while is_changed do
   is_changed = false
   for r, c, val in tools.each(grid) do
      if val ~= "." then
         goto continue
      end

      local neighbors = {}
      for _, d in ipairs(tools.DIRS4) do
         local nr, nc = r + d[1], c + d[2]
         neighbors[#neighbors + 1] = { nr, nc }
      end

      local matches = {}
      local hurdles = {}
      for _, n in ipairs(neighbors) do
         local key = tools.get(grid, n[1], n[2], "#")
         if key == "#" then
            hurdles[#hurdles + 1] = n
         elseif key == "." then
         elseif is_match(key, n, { r, c }) then
            matches[#matches + 1] = n
         else
            hurdles[#hurdles + 1] = n
         end
      end

      if #matches == 2 then
         local dir1 = get_dir({ r, c }, matches[1])
         local dir2 = get_dir({ r, c }, matches[2])
         local pipe = get_pipe_from_two(dir1, dir2)
         tools.set(grid, r, c, pipe)
         is_changed = true
      elseif #hurdles == 2 then
         local dir1 = get_dir({ r, c }, hurdles[1])
         local dir2 = get_dir({ r, c }, hurdles[2])
         local pipe = get_pipe_from_two(dir1, dir2, -1)
         tools.set(grid, r, c, pipe)
         is_changed = true
      end

      ::continue::
   end
end

local print_time = 0
for r, c, val in tools.each(grid) do
   local base = costs[val]
   if base then
      local position_factor = 1 + (r - 1) + (c - 1) * 1000
      print_time = print_time + base * position_factor
   end
end

print("This board would take " .. print_time .. " to print!")
tools.print_grid(grid, "")
