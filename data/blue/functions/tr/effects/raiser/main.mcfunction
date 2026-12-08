scoreboard players add @s blue.tr.ambient 1
execute if score #.60 blue.misc matches 15 run function blue:tr/effects/raiser/proficiency
execute as @e[distance=1..15,type=experience_orb] run function blue:tr/effects/raiser/orb
execute store success score #.temp0 blue.misc if entity @s[scores={blue.tr.combat=..1200},level=20..,predicate=blue:tr/raiser_charge]
execute if score #.temp0 blue.misc matches 1 unless score @s blue.tr.primary_cooldown matches 85.. anchored eyes positioned ^ ^ ^0.2 positioned ~ ~-0.4 ~ run function blue:tr/effects/raiser/piercer/charge
execute if score #.temp0 blue.misc matches 1 unless score @s blue.tr.primary_cooldown matches 85.. run return 0
execute if score @s blue.tr.primary_data matches 1.. run function blue:tr/effects/raiser/piercer/reset
execute unless score @s blue.tr.ambient matches 7.. run return 0
scoreboard players set @s blue.tr.ambient 1
execute if entity @s[level=100..] run particle effect ~ ~0.4 ~ 0.25 0.3 0.25 0 1 normal @a[scores={blue.particles=1..},distance=..64]
execute if entity @s[level=100..] run particle effect ~ ~0.4 ~ 0.25 0.3 0.25 0 1 normal @a[scores={blue.particles=2..},distance=..64]
execute if entity @s[level=60..99] run particle effect ~ ~0.4 ~ 0.2 0.3 0.2 0 1 normal @a[scores={blue.particles=1..},distance=..64]
execute if entity @s[level=30..59] run particle entity_effect ~ ~0.4 ~ 0.15 0.3 0.15 0 1 normal @a[scores={blue.particles=1..},distance=..64]
xp add @s[level=..19] 1