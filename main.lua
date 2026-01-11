local GRID_W, GRID_H = 1000, 1000
local X_AXI_SPACE = 200
local CELL = GRID_W / X_AXI_SPACE
local EMPTY, SAND = 0, 1
local grid = {}

function love.load()
	love.window.setMode(GRID_W, GRID_H)

	for y = 1, GRID_H / CELL do
		grid[y] = {}
		for x = 1, GRID_H / CELL do
			grid[y][x] = EMPTY
		end
	end
end

function love.mousepressed(mx, my)
	local x = math.floor(mx / CELL) + 1
	local y = math.floor(my / CELL) + 1
	print(x)

	if grid[y] and grid[y][x] then
		grid[y][x] = SAND
	end
end

function love.update(dt)
	grid[1][1] = SAND
	grid[1][X_AXI_SPACE] = SAND
	grid[1][X_AXI_SPACE / 2] = SAND

	for y = GRID_H / CELL - 1, 1, -1 do
		for x = 1, GRID_W / CELL do
			if grid[y][x] == SAND then
				if grid[y + 1][x] == EMPTY then
					grid[y][x] = EMPTY
					grid[y + 1][x] = SAND
				elseif x > 1 and grid[y + 1][x - 1] == EMPTY then
					grid[y][x] = EMPTY
					grid[y + 1][x - 1] = SAND
				elseif x < GRID_W / CELL and grid[y + 1][x + 1] == EMPTY then
					grid[y][x] = EMPTY
					grid[y + 1][x + 1] = SAND
				end
			end
		end
	end
end

function love.draw()
	for y = 1, GRID_H / CELL do
		for x = 1, GRID_W / CELL do
			if grid[y][x] == SAND then
				love.graphics.rectangle("line", (x - 1) * CELL, (y - 1) * CELL, CELL, CELL)
			end
		end
	end
end
