kill @e[tag=blue.tr.rib.hitbox,predicate=blue:shared/id_link,type=interaction]
summon wither_skull ^ ^-0.2 ^2 {acceleration_power:0.0225d,Tags:["blue.tr.rib.skull","blue.tr.new"]}
execute as @e[tag=blue.tr.new,type=wither_skull,distance=..8,limit=1] positioned as @s run tp @s ~ ~ ~ ~180 ~
scoreboard players set @s blue.tr.primary_cooldown 220
execute positioned 0.0 0 0.0 positioned ^ ^ ^2.5 summon marker run function blue:shared/shootfacing
data modify entity @e[tag=blue.tr.new,type=wither_skull,distance=..8,limit=1] Motion set from storage blue:shared Pos
summon marker ~ ~ ~ {Tags:["blue.tr.rib.skull_mount","blue.tr.entity"]}
scoreboard players operation @e[tag=blue.tr.rib.skull_mount,predicate=!blue:shared/has_vehicle,type=marker,distance=..1,limit=1] blue.id = @s blue.id
ride @e[tag=blue.tr.rib.skull_mount,predicate=!blue:shared/has_vehicle,type=marker,distance=..1,limit=1] mount @e[tag=blue.tr.new,type=wither_skull,distance=..8,limit=1]
tag @e[tag=blue.tr.new,type=wither_skull,distance=..8,limit=1] remove blue.tr.new
execute if predicate blue:shared/in_fortress run scoreboard players set @s blue.tr.primary_cooldown 140
playsound entity.wither.shoot player @a ~ ~ ~ 1.5 1.2
particle smoke ^ ^ ^3 0.1 0.1 0.1 0.05 8