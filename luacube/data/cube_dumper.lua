-- cube dumper object
-- @author: LucaGoubelle

CubeDumper = {}

function CubeDumper:new()
    local obj = {}
    setmetatable(obj, self)
    self.__index = self
    return obj
end

-----------------------------------
-------LOGIC METHODS --------------
-----------------------------------

function CubeDumper:_dumpRow(row)
    local content = {"[ "}
    for _,elem in pairs(row) do
        local e = {"\"", elem, "\""}
        table.insert(content, table.concat(e, "") )
        table.insert(content, ", ")
    end
    table.remove(content)
    table.insert(content, " ]")
    return table.concat(content, "")
end

function CubeDumper:_dumpFace(face, name)
    local content = {"\"", name, "\": [ "}
    for _,row in pairs(face) do
        table.insert(content, self:_dumpRow(row))
        table.insert(content, ", ")
    end
    table.remove(content)
    table.insert(" ]")
    return table.concat(content, "")
end

-----------------------------------
-------CALLABLE METHODS -----------
-----------------------------------

function CubeDumper:dump(cube) -- cube nil ???
    local content = {"{\n"}
    table.insert(content, self:_dumpFace(cube.back, "back"))
    table.insert(content, ",\n")
    table.insert(content, self:_dumpFace(cube.up, "up"))
    table.insert(content, ",\n")
    table.insert(content, self:_dumpFace(cube.front, "front"))
    table.insert(content, ",\n")
    table.insert(content, self:_dumpFace(cube.left, "left"))
    table.insert(content, ",\n")
    table.insert(content, self:_dumpFace(cube.right, "right"))
    table.insert(content, ",\n")
    table.insert(content, self:_dumpFace(cube.down, "down"))
    table.insert(content, "\n}\n")
    return table.concat(content, "")
end
