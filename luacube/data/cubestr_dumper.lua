-- cubestr dumper
-- @author: LucaGoubelle

CubeStrDumper = {}

function CubeStrDumper:new()
    local obj = {
        hmap = {
            green="G",
            blue="B",
            red="R",
            orange="O",
            white="W",
            yellow="Y",
        }
    }
    setmetatable(obj, self)
    self.__index = self
    return obj
end

-----------------------------------
-------LOGIC METHODS --------------
-----------------------------------

function CubeStrDumper:_dumpFace(face)
    local content = {}
    for _,row in pairs(face) do
        for _,elem in pairs(row) do
            table.insert(content, self.hmap[elem])
        end
    end
    return table.concat(content, "")
end

-----------------------------------
-------CALLABLE METHODS -----------
-----------------------------------

function CubeStrDumper:dump(cube)
    local content = {}
    table.insert(content, self:_dumpFace(cube.back))
    table.insert(content, "_")
    table.insert(content, self:_dumpFace(cube.up))
    table.insert(content, "_")
    table.insert(content, self:_dumpFace(cube.front))
    table.insert(content, "_")
    table.insert(content, self:_dumpFace(cube.left))
    table.insert(content, "_")
    table.insert(content, self:_dumpFace(cube.right))
    table.insert(content, "_")
    table.insert(content, self:_dumpFace(cube.down))
    return table.concat(content, "")
end
