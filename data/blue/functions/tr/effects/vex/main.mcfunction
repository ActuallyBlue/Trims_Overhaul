scoreboard players add @s blue.tr.primary_data 1
scoreboard players remove @s[scores={blue.tr.secondary_cooldown=1..}] blue.tr.secondary_cooldown 1
execute store success score #.temp blue.misc if predicate blue:tr/isolation
execute if score #.temp blue.misc matches 0 store result score @s blue.tr.secondary_data if entity @a[gamemode=!spectator,gamemode=!creative,predicate=!blue:tr/true_invis,distance=0.01..9,limit=2]
execute if score #.temp blue.misc matches 0 if score @s blue.tr.secondary_data matches 0 store result score @s blue.tr.secondary_data if entity @e[type=!#blue:shared/peaceful,type=!player,distance=0.01..5,limit=2]
execute if score #.temp blue.misc matches 1 run scoreboard players set @s blue.tr.secondary_data 1
execute unless score @s blue.tr.secondary_data matches 1 if entity @s[tag=blue.tr.vex.isolated] run function blue:tr/effects/vex/de-isolate
execute if score @s blue.tr.primary_data matches 1..6 if entity @s[predicate=blue:shared/is_sneaking,advancements={blue:tr/not_sneaking=true}] rotated ~ -20 run function blue:tr/effects/vex/lunge/start
execute if score @s blue.tr.primary_data matches 7.. if entity @s[predicate=blue:shared/is_sneaking,advancements={blue:tr/not_sneaking=true}] run function blue:tr/effects/vex/lunge/pre
execute if score @s blue.tr.primary_data matches ..-1 run function blue:tr/effects/vex/lunge/active
execute if score @s blue.tr.secondary_data matches 1 run function blue:tr/effects/vex/isolation
execute if score @s blue.tr.secondary_data matches 1 run return 0
execute if score @s blue.tr.ambient matches 2 run particle crit ~ ~0.9 ~ 0.25 0.3 0.25 0 1 normal @a[scores={blue.particles=2..},distance=..64]
execute if score @s blue.tr.ambient matches 4.. store success score @s blue.tr.ambient run particle crit ~ ~0.9 ~ 0.25 0.3 0.25 0 1 normal @a[scores={blue.particles=1..},distance=..64]
scoreboard players add @s blue.tr.ambient 1