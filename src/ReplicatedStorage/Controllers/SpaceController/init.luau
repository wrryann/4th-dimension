local Space = {}

Space.Dimension = 2
Space.Size = 5
Space.SpaceBetween = 4
Space.Center = nil

local PointModel: Part = script.Point
local PointFolder = Instance.new("Folder")
PointFolder.Parent = workspace

function Space.Generate() 
    for i, v in pairs(PointFolder:GetChildren()) do
        v:Destroy()
    end

    Space.Center = Vector3.new(-Space.Size * Space.SpaceBetween / 2 + (Space.SpaceBetween / 2), 0, -Space.Size * Space.SpaceBetween / 2 + (Space.SpaceBetween / 2))

    for x = 0, Space.Size - 1 do
	    for z = 0, Space.Size - 1 do
            if Space.Dimension == 3 then
                for y = 0, Space.Size - 1 do
                    local Dot = PointModel:Clone()
            
                    -- here we position the dot in a grid pattern
                    Dot.Position = Space.Center + Vector3.new(x * Space.SpaceBetween, y * Space.SpaceBetween, z * Space.SpaceBetween)
                    Dot.Parent = PointFolder
                end
            end
            local Dot = PointModel:Clone()
            
            -- here we position the dot in a grid pattern
            Dot.Position = Space.Center + Vector3.new(x * Space.SpaceBetween, 0, z * Space.SpaceBetween)
            Dot.Parent = PointFolder
        end
    end
end

function Space.Init() 
    Space.Generate()
end

return Space