scoreboard players remove @s[scores={blue.tr.secondary_cooldown=1..}] blue.tr.secondary_cooldown 1
scoreboard players add @s blue.tr.ambient 1
execute if score @s blue.tr.ambient matches 4.. store success score @s blue.tr.ambient run particle enchant ~ ~1.1 ~ 0.3 0.3 0.3 0.35 1 normal @a[scores={blue.particles=1..},distance=..64]
effect give @s[predicate=blue:shared/is_sneaking,predicate=!blue:shared/on_ground] slow_falling 1 0 true
execute if items entity @s weapon fishing_rod as @e[distance=1.25..32,tag=!blue.tr.checked,predicate=blue:shared/in_world,type=fishing_bobber] positioned as @s run function blue:tr/effects/wayfinder/grapple
execute if score @s blue.tr.ambient matches 2 run particle enchant ~ ~1.1 ~ 0.3 0.3 0.3 0.4 1 normal @a[scores={blue.particles=2..},distance=..64]
tag @s[tag=blue.tr.wayfinder.warping] remove blue.tr.wayfinder.warping
execute if entity @s[scores={blue.tr.combat=0..},predicate=blue:tr/hold_compass,predicate=!blue:shared/moving] run function blue:tr/effects/wayfinder/warp/charge
execute if score @s blue.tr.primary_data matches 1.. if entity @s[tag=!blue.tr.wayfinder.warping] run function blue:tr/effects/wayfinder/warp/exit
execute unless score #.20 blue.misc matches 3 unless score #.20 blue.misc matches 13 run return fail
execute if dimension overworld if score #.wayfinder.void_return blue.config matches 1 if entity @s[y=0,dy=-10000,predicate=!blue:shared/in_world] run function blue:tr/effects/wayfinder/explorer/return
execute if score #.wayfinder.tracker_range blue.config matches 2.. if entity @s[predicate=blue:shared/is_sneaking,predicate=blue:tr/explorer] positioned as @p[distance=4..,tag=!blue.tr.trim.eye,gamemode=!spectator] run function blue:tr/effects/wayfinder/locator
execute if score #.wayfinder.tracker_range blue.config matches 1 if entity @s[predicate=blue:shared/is_sneaking,predicate=blue:tr/explorer] positioned as @p[distance=4..240,tag=!blue.tr.trim.eye,gamemode=!spectator] run function blue:tr/effects/wayfinder/locator
effect clear @s slowness
execute unless score @s blue.tr.trophy_data matches 1.. unless predicate {"condition":"entity_properties","type":"entity_properties","entity":"this","predicate":{"flags":{"is_sprinting":true}}} run return run scoreboard players reset @s blue.tr.secondary_data
scoreboard players remove @s[scores={blue.tr.trophy_data=1..}] blue.tr.trophy_data 1
effect give @s jump_boost 1 0 true
execute unless entity @s[scores={blue.tr.combat=-300..},predicate=blue:tr/explorer] run scoreboard players reset @s blue.tr.secondary_data
execute if score @s blue.tr.combat matches -300.. if predicate blue:tr/explorer run return run function blue:tr/effects/wayfinder/explorer/bonus
effect give @s speed 1 1 true