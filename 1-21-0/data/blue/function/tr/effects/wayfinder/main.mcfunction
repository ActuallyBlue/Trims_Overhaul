scoreboard players add @s blue.tr.ambient 1
execute if score @s blue.tr.ambient matches 4.. store success score @s blue.tr.ambient run particle enchant ~ ~1.1 ~ 0.3 0.3 0.3 0.4 1 normal @a[scores={blue.particles=1..}]
execute if predicate {"condition":"entity_properties","entity":"this","predicate":{"flags":{"is_sneaking":true,"is_on_ground":false}}} run effect give @s slow_falling 1 0 true
execute if items entity @s weapon fishing_rod as @e[distance=1.25..32,tag=!blue.tr.checked,type=fishing_bobber] at @s run function blue:tr/effects/wayfinder/grapple
execute if score @s blue.tr.ambient matches 2 run particle enchant ~ ~1.1 ~ 0.3 0.3 0.3 0.4 1 normal @a[scores={blue.particles=2..}]
tag @s[tag=blue.tr.wayfinder.warping] remove blue.tr.wayfinder.warping
execute if entity @s[scores={blue.tr.combat=0..},predicate=blue:tr/hold_compass,predicate=!blue:tr/moving] run function blue:tr/effects/wayfinder/warp/charge
execute if score @s blue.tr.primary_data matches 1.. unless entity @s[tag=blue.tr.wayfinder.warping] run function blue:tr/effects/wayfinder/warp/exit
execute unless score #.20 blue.misc matches 3 unless score #.20 blue.misc matches 13 run return fail
execute if dimension overworld if score #.wayfinder.void_return blue.config matches 1 unless predicate {"condition":"location_check","predicate":{"block":{}}} if entity @s[y=0,dy=-10000] run function blue:tr/effects/wayfinder/explorer/return
execute if score #.wayfinder.tracker_range blue.config matches 2.. if entity @s[predicate=blue:shared/is_sneaking,predicate=blue:tr/explorer] at @p[distance=4..,gamemode=!spectator] run function blue:tr/effects/wayfinder/locator
execute if score #.wayfinder.tracker_range blue.config matches 1 if entity @s[predicate=blue:shared/is_sneaking,predicate=blue:tr/explorer] at @p[distance=4..240,gamemode=!spectator] run function blue:tr/effects/wayfinder/locator
effect clear @s slowness
execute unless predicate blue:shared/is_sprinting run return run scoreboard players reset @s blue.tr.secondary_data
effect give @s jump_boost 1 0 true
execute if score @s blue.tr.combat matches -300.. if predicate blue:tr/explorer run return run function blue:tr/effects/wayfinder/explorer/bonus
effect give @s speed 1 1 true