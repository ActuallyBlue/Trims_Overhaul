execute summon area_effect_cloud run data modify storage blue:shared Pos set from entity @s Pos
execute store result score #x blue.misc run data get storage blue:shared Pos[0] 1000
execute store result score #y blue.misc run data get storage blue:shared Pos[1] 1000
execute store result score #z blue.misc run data get storage blue:shared Pos[2] 1000
scoreboard players operation #x blue.misc += #y blue.misc
scoreboard players operation #x blue.misc += #z blue.misc
scoreboard players operation #z blue.misc = @s blue.tr.fourth_data
execute unless score #x blue.misc = #z blue.misc run scoreboard players operation @s blue.tr.fourth_data = #x blue.misc
execute unless score #x blue.misc = #z blue.misc run return 0
execute if score @s blue.tr.primary_cooldown matches 1.. run function blue:tr/effects/display_primary_cooldown
execute if score @s blue.tr.primary_cooldown matches 1.. run return 0
tag @s add blue.tr.wayfinder.warping
item replace block 200600 2 200600 container.10 from entity @s weapon.offhand
execute store success score #.temp blue.misc run data modify storage blue:trims item.Item set from block 200600 2 200600 Items[{Slot:10b}]
execute if score @s blue.tr.primary_data matches 1.. if score #.temp blue.misc matches 1 run tag @s remove blue.tr.wayfinder.warping
execute if score @s blue.tr.primary_data matches 1.. if score #.temp blue.misc matches 1 run return 0
execute unless data storage blue:trims item.Item{id:"minecraft:compass",tag:{LodestonePos:{}}} unless data storage blue:trims item.Item{id:"minecraft:recovery_compass"} run return 0
execute unless score #.wayfinder.warp_type blue.config matches 1..2 if data storage blue:trims item.Item{id:"minecraft:compass",tag:{LodestonePos:{}}} run title @s actionbar [{"translate":"item.minecraft.lodestone_compass"},"-",{"translate":"blue.tr.warp_name","fallback":"Warp"},{"translate":"blue.tr.is_disabled","fallback":" is disabled on this server","color":"gray"}]
execute unless score #.wayfinder.warp_type blue.config matches 1..2 if data storage blue:trims item.Item{id:"minecraft:compass",tag:{LodestonePos:{}}} run return 0
execute unless score #.wayfinder.warp_type blue.config matches 1 if data storage blue:trims item.Item{id:"minecraft:recovery_compass"} unless score #.wayfinder.warp_type blue.config matches 3 run title @s actionbar [{"translate":"item.minecraft.recovery_compass"},"-",{"translate":"blue.tr.warp_name","fallback":"Warp"},{"translate":"blue.tr.is_disabled","fallback":" is disabled on this server","color":"gray"}]
execute unless score #.wayfinder.warp_type blue.config matches 1 if data storage blue:trims item.Item{id:"minecraft:recovery_compass"} unless score #.wayfinder.warp_type blue.config matches 3 run return 0
execute if data storage blue:trims item.Item.tag.smithed.ignore run title @s actionbar {"translate":"blue.tr.important_compass","fallback":"This compass appears to be important to another datapack."}
execute if data storage blue:trims item.Item.tag.smithed.ignore run return 0
scoreboard players add @s blue.tr.primary_data 1
particle enchant ~ ~1.3 ~ 0.2 0.15 0.2 2 1
scoreboard players operation #.link blue.id = @s blue.id
execute if score @s blue.tr.primary_data matches 1 run function blue:tr/effects/wayfinder/warp/first
execute unless data storage blue:trims item.Item{id:"minecraft:compass"} at @e[tag=blue.tr.wayfinder.warp,predicate=blue:shared/id_link,type=marker,limit=1] run particle nautilus ~ ~1.5 ~ 0.3 0.45 0.3 1.4 2
execute at @e[tag=blue.tr.wayfinder.warp,predicate=blue:shared/id_link,type=marker,limit=1] run particle enchant ~ ~1.3 ~ 0.2 0.15 0.2 0.6 3
particle enchant ~ ~1.2 ~ 0.2 0.15 0.2 0.6 4
execute unless score @s blue.tr.primary_data matches 100.. run return 0
execute if data storage blue:trims item.Item{id:"minecraft:compass"} if score @s blue.tr.primary_data matches 205.. run function blue:tr/effects/wayfinder/warp/teleport
execute if data storage blue:trims item.Item{id:"minecraft:compass"} at @e[tag=blue.tr.wayfinder.warp,predicate=blue:shared/id_link,type=marker,limit=1] run particle portal ~ ~1.1 ~ 0.1 0.2 0.1 0.9 3
execute if data storage blue:trims item.Item{id:"minecraft:compass"} run particle reverse_portal ~ ~1.2 ~ 0.2 0.3 0.2 0.1 2
execute unless data storage blue:trims item.Item{id:"minecraft:compass"} if score @s blue.tr.primary_data matches 235.. run function blue:tr/effects/wayfinder/warp/teleport
execute unless data storage blue:trims item.Item{id:"minecraft:compass"} at @e[tag=blue.tr.wayfinder.warp,predicate=blue:shared/id_link,type=marker,limit=1] run particle nautilus ~ ~1.5 ~ 0.3 0.45 0.3 1.4 2
execute unless data storage blue:trims item.Item{id:"minecraft:compass"} run particle sculk_charge_pop ~ ~1 ~ 0.3 0.4 0.3 0.15 1
execute at @e[tag=blue.tr.wayfinder.warp,predicate=blue:shared/id_link,type=marker,limit=1] run particle enchant ~ ~1.3 ~ 0.2 0.15 0.2 0.6 7
particle enchant ~ ~1.2 ~ 0.2 0.15 0.2 0.6 7