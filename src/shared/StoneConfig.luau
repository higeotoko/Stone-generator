--!strict
-- 石の生成ルールをまとめた共有設定（サーバー・クライアント両方から読める）
local StoneConfig = {
	SpawnInterval = 3, -- 何秒ごとに石を出すか
	MaxStones = 30, -- 同時に存在できる最大数
	SpawnRadius = 40, -- 原点からどこまでの範囲に出すか
	MinSize = 1,
	MaxSize = 4,
}

return StoneConfig
