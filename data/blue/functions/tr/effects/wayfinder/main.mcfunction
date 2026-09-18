scoreboard players add @s blue.tr.ambient 1
execute if score @s blue.tr.ambient matches 4.. store success score @s blue.tr.ambient run particle enchant ~ ~1.1 ~ 0.3 0.3 0.3 0.4 1 normal @a[scores={blue.particles=1..},distance=..64]
execute if predicate blue:shared/is_sneaking run effect give @s slow_falling 1 0 true
execute if predicate blue:tr/holding_rod as @e[distance=1.25..32,tag=!blue.tr.checked,type=fishing_bobber] at @s run function blue:tr/effects/wayfinder/grapple
execute if score @s blue.tr.ambient matches 2 run particle enchant ~ ~1.1 ~ 0.3 0.3 0.3 0.4 1 normal @a[scores={blue.particles=2..},distance=..64]
tag @s[tag=blue.tr.wayfinder.warping] remove blue.tr.wayfinder.warping
execute if entity @s[scores={blue.tr.combat=0..},predicate=blue:tr/hold_compass] run function blue:tr/effects/wayfinder/warp/charge
execute if score @s blue.tr.primary_data matches 1.. unless entity @s[tag=blue.tr.wayfinder.warping] run function blue:tr/effects/wayfinder/warp/exit
execute unless score #.20 blue.misc matches 3 unless score #.20 blue.misc matches 13 run return 0
execute if dimension overworld if score #.wayfinder.void_return blue.config matches 1 if entity @s[y=0,dy=-10000,predicate=!blue:shared/out_of_world] run function blue:tr/effects/wayfinder/explorer/return
execute if score #.wayfinder.tracker_range blue.config matches 2.. if entity @s[predicate=blue:shared/is_sneaking,predicate=blue:tr/explorer] as @p[distance=4..,gamemode=!spectator] at @s run function blue:tr/effects/wayfinder/locator
execute if score #.wayfinder.tracker_range blue.config matches 1 if entity @s[predicate=blue:shared/is_sneaking,predicate=blue:tr/explorer] as @p[distance=4..240,gamemode=!spectator] at @s run function blue:tr/effects/wayfinder/locator
effect clear @s slowness
effect give @s[scores={blue.food=..5}] saturation 1 0 true
execute store success score #.temp blue.misc if predicate blue:shared/is_sprinting
execute unless score #.temp blue.misc matches 1 run scoreboard players reset @s blue.tr.secondary_data
execute unless score #.temp blue.misc matches 1 run return 0
execute if score @s blue.tr.combat matches -300.. if predicate blue:tr/explorer run function blue:tr/effects/wayfinder/explorer/bonus
effect give @s jump_boost 1 0 true
effect give @s speed 1 1 true