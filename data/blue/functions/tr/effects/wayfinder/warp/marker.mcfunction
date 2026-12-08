data modify entity @s Pos set from storage blue:trims temp.warp.Pos
execute if data storage blue:trims item.Item{id:"minecraft:compass"} at @s align xyz run tp @s ~0.5 ~1 ~0.5
execute unless data storage blue:trims item.Item{id:"minecraft:compass"} at @s align xyz run tp @s ~0.5 ~-1 ~0.5
scoreboard players operation @s blue.id = #.link blue.id
execute at @s run forceload add ~ ~
tag @s add blue.tr.wayfinder.warp
tag @s add smithed.strict