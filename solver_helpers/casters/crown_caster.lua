-- crown caster
-- @author: LucaGoubelle
CrownCaster={}

function CrownCaster:new()
    local obj = {}
    setmetatable(obj, self)
    self.__index = self
    return obj
end

function CrownCaster:cast(crown)
    local result = {}
    for _,row in pairs(crown) do
        for _,elem in pairs(row) do
            table.insert(result, (elem=="yellow" and "T" or "F"))
        end
        table.insert(result, "_")
    end
    return table.concat(result, "")
end
