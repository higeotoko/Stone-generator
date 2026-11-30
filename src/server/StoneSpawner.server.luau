--!strict
-- 一定間隔でランダムな石を生成するサーバースクリプト
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")

local StoneConfig = require(ReplicatedStorage.Shared.StoneConfig)

local STONE_TAG = "Stone"
local rng = Random.new()

local stonesFolder = Instance.new("Folder")
stonesFolder.Name = "Stones"
stonesFolder.Parent = workspace

local function spawnStone()
	if #CollectionService:GetTagged(STONE_TAG) >= StoneConfig.MaxStones then
		return
	end

	local size = rng:NextNumber(StoneConfig.MinSize, StoneConfig.MaxSize)
	local r = StoneConfig.SpawnRadius

	local stone = Instance.new("Part")
	stone.Name = "Stone"
	stone.Shape = Enum.PartType.Ball
	stone.Size = Vector3.new(size, size * rng:NextNumber(0.6, 1), size)
	stone.Material = Enum.Material.Slate
	stone.Color = Color3.fromRGB(110, 110, 115):Lerp(Color3.fromRGB(160, 150, 140), rng:NextNumber())
	stone.Position = Vector3.new(rng:NextNumber(-r, r), 20, rng:NextNumber(-r, r))
	stone.Parent = stonesFolder

	CollectionService:AddTag(stone, STONE_TAG)
end

while true do
	spawnStone()
	task.wait(StoneConfig.SpawnInterval)
end
