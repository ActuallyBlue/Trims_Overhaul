scoreboard players remove @s[scores={blue.tr.secondary_cooldown=1..}] blue.tr.secondary_cooldown 1
scoreboard players add @s blue.tr.ambient 1
execute if score @s blue.tr.ambient matches 4.. store success score @s blue.tr.ambient run particle enchant ~ ~1.1 ~ 0.3 0.3 0.3 0.35 1 normal @a[scores={blue.particles=1..},distance=..64]
execute if predicate blue:shared/is_sneaking run effect give @s slow_falling 1 0 true
execute if predicate blue:tr/holding_rod as @e[distance=1.25..32,tag=!blue.tr.checked,predicate=blue:shared/in_world,type=fishing_bobber] positioned as @s run function blue:tr/effects/wayfinder/grapple
execute if score @s blue.tr.ambient matches 2 run particle enchant ~ ~1.1 ~ 0.3 0.3 0.3 0.4 1 normal @a[scores={blue.particles=2..},distance=..64]
tag @s[tag=blue.tr.wayfinder.warping] remove blue.tr.wayfinder.warping
execute if entity @s[scores={blue.tr.combat=0..},predicate=blue:tr/hold_compass] run function blue:tr/effects/wayfinder/warp/charge
execute if score @s blue.tr.primary_data matches 1.. if entity @s[tag=!blue.tr.wayfinder.warping] run function blue:tr/effects/wayfinder/warp/exit
execute unless score #.20 blue.misc matches 3 unless score #.20 blue.misc matches 13 run return 0
execute if dimension overworld if score #.wayfinder.void_return blue.config matches 1 if entity @s[y=0,dy=-10000,predicate=!blue:shared/in_world] run function blue:tr/effects/wayfinder/explorer/return
execute if score #.wayfinder.tracker_range blue.config matches 2.. if entity @s[predicate=blue:shared/is_sneaking,predicate=blue:tr/explorer] positioned as @p[distance=4..,tag=!blue.tr.trim.eye,gamemode=!spectator] run function blue:tr/effects/wayfinder/locator
execute if score #.wayfinder.tracker_range blue.config matches 1 if entity @s[predicate=blue:shared/is_sneaking,predicate=blue:tr/explorer] positioned as @p[distance=4..240,tag=!blue.tr.trim.eye,gamemode=!spectator] run function blue:tr/effects/wayfinder/locator
effect clear @s slowness
execute store success score #.temp blue.misc if predicate blue:shared/is_sprinting
execute if score @s blue.tr.trophy_data matches 1.. run scoreboard players set #.temp blue.misc 1
execute unless score #.temp blue.misc matches 1 run scoreboard players reset @s blue.tr.secondary_data
execute unless score #.temp blue.misc matches 1 run return 0
scoreboard players remove @s[scores={blue.tr.trophy_data=1..}] blue.tr.trophy_data 1
effect give @s jump_boost 1 0 true
execute unless entity @s[scores={blue.tr.combat=-300..},predicate=blue:tr/explorer] run scoreboard players reset @s blue.tr.secondary_data
execute if score @s blue.tr.combat matches -300.. if predicate blue:tr/explorer run function blue:tr/effects/wayfinder/explorer/bonus
effect give @s speed 1 1 true