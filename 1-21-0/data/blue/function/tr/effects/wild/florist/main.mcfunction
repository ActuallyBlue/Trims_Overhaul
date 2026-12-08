tag @s add blue.tr.wild.florist
scoreboard players set #.temp blue.misc 0
execute positioned ^ ^ ^1 store success score #.temp blue.misc run tp @e[tag=blue.tr.wild.florist_hitbox,predicate=blue:shared/id_link,limit=1,type=interaction] ~ ~-0.2 ~
execute if score #.temp blue.misc matches 0 unless entity @e[tag=blue.tr.wild.florist_hitbox,predicate=blue:shared/id_link,limit=1,type=interaction] positioned ^ ^ ^1 positioned ~ ~-0.2 ~ summon interaction run function blue:tr/effects/wild/florist/spawn_interaction
execute positioned ^ ^ ^1 as @e[tag=blue.tr.wild.florist_hitbox,predicate=blue:shared/id_link,distance=..5,nbt={interaction:{}},limit=1,type=interaction] on target if entity @s[tag=blue.tr.current_tick] run scoreboard players set #.temp blue.misc -1
execute unless score #.temp blue.misc matches -1 run return fail
scoreboard players set @s blue.tr.secondary_cooldown 30
kill @e[tag=blue.tr.wild.florist_hitbox,predicate=blue:shared/id_link,distance=..24,type=interaction]
item replace block 200600 2 200600 container.10 from entity @s weapon
data modify storage blue:trims item.Item.id set from block 200600 2 200600 Items[{Slot:10b}].id
function blue:tr/effects/wild/florist/particle with storage blue:trims item.Item
execute if data storage blue:trims item.Item{id:"minecraft:dandelion"} run effect give @s saturation 4 0
execute if data storage blue:trims item.Item{id:"minecraft:poppy"} run effect give @s night_vision 5 0
execute if data storage blue:trims item.Item{id:"minecraft:blue_orchid"} run effect give @s saturation 5 0
execute if data storage blue:trims item.Item{id:"minecraft:allium"} run effect give @s fire_resistance 3 0
execute if data storage blue:trims item.Item{id:"minecraft:azure_bluet"} run effect give @s blindness 11 0
execute if data storage blue:trims item.Item{id:"minecraft:red_tulip"} run effect give @s weakness 7 0
execute if data storage blue:trims item.Item{id:"minecraft:orange_tulip"} run effect give @s weakness 7 0
execute if data storage blue:trims item.Item{id:"minecraft:white_tulip"} run effect give @s weakness 7 0
execute if data storage blue:trims item.Item{id:"minecraft:pink_tulip"} run effect give @s weakness 7 0
execute if data storage blue:trims item.Item{id:"minecraft:oxeye_daisy"} run effect give @s regeneration 7 0
execute if data storage blue:trims item.Item{id:"minecraft:cornflower"} run effect give @s jump_boost 5 0
execute if data storage blue:trims item.Item{id:"minecraft:lily_of_the_valley"} run effect give @s poison 11 0
execute if data storage blue:trims item.Item{id:"minecraft:wither_rose"} run effect give @s wither 7 0
execute if data storage blue:trims item.Item{id:"minecraft:torchflower"} run effect give @s night_vision 5 0
effect clear @s hunger
effect give @s saturation 2 0
function #blue:tr/compat/florist
item modify entity @s[gamemode=!creative] weapon blue:shared/reduce_count
playsound block.flowering_azalea.break player @a[distance=..20] ~ ~ ~ 1 0.5
playsound entity.generic.eat player @a[distance=..20] ~ ~ ~ 0.7 1.5