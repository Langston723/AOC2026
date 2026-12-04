local input = require("lib.input")
local M = require("lib.matrix")

local lines = input.lines("03day/real.txt")

-- create the grid
local grid = {}
for _, line in ipairs(lines) do
   local row = {}
   for chr in line:gmatch(".") do
      row[#row + 1] = chr
   end
   grid[#grid + 1] = row
end

-- M.print_grid(grid, "")

local rows = #grid
local cols = #grid[1]

-- there are about 1500 trees
-- the grid is about 20000 items
local trees = {}
for r, c, val in M.each(grid) do
   if val == "#" then
      trees[#trees + 1] = { r = r, c = c }
   end
end

local sum_squares = 0 -- answer for Part 1 and 2

for i = 1, #trees do
   local A = trees[i]

   for j = i + 1, #trees do
      local B = trees[j]

      if B.r ~= A.r then
         break
      end

      dc = B.c - A.c

      if
         M.is_inbounds(A.r + dc, A.c, rows, cols)
         and M.is_inbounds(B.r + dc, B.c, rows, cols)
         and grid[A.r + dc][A.c] == "#"
         and grid[B.r + dc][B.c] == "#"
      then
         sum_squares = sum_squares + 1
      end
   end
end

print("Part 1 = " .. sum_squares)

for i = 1, #trees do
   local A = trees[i]

   for j = i + 1, #trees do
      local B = trees[j]

      if B.r == A.r or B.c == A.c then
         goto continue
      end

      dr = B.r - A.r
      dc = B.c - A.c

      if dr <= 0 or dc <= 0 then
         goto continue
      end

      if
         M.is_inbounds(A.r + dc, A.c - dr, rows, cols)
         and M.is_inbounds(B.r + dc, B.c - dr, rows, cols)
         and grid[A.r + dc][A.c - dr] == "#"
         and grid[B.r + dc][B.c - dr] == "#"
      then
         sum_squares = sum_squares + 1
      end

      ::continue::
   end
end

print("Part 2 = " .. sum_squares)
