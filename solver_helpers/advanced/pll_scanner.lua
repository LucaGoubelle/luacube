-- PLL scanner
-- @author: LucaGoubelle
PLLScanner={}

function PLLScanner:new()
    local obj = {
        hmap = {
            blue="B",
            red="R",
            green="G",
            orange="O",
            white="W",
            yellow="Y"
        }
    }
    setmetatable(obj, self)
    self.__index = self
    return obj
end

function PLLScanner:_scanRow(face)
    local result = {}
    for _,elem in pairs(face[1]) do
        table.insert(result, self.hmap[elem])
    end
    return table.concat(result, "")
end

function PLLScanner:scanPLL(cube)
    local result = {}
    table.insert(result, self:_scanRow(cube.front))
    table.insert(result, "_")
    table.insert(result, self:_scanRow(cube.right))
    table.insert(result, "_")
    table.insert(result, self:_scanRow(cube.back))
    table.insert(result, "_")
    table.insert(result, self:_scanRow(cube.left))
    return table.concat(result, "")
end
