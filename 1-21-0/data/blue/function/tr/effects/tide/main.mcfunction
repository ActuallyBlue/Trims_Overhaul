execute if score @s blue.tr.secondary_cooldown matches 1.. run function blue:tr/effects/secondary_cooldown
scoreboard players set #.tide.recharge blue.misc 90
execute store success score #.swimming blue.misc if predicate blue:shared/is_swimming
execute store success score @s blue.tr.ambient unless score @s blue.tr.ambient matches 1
execute unless score @s blue.tr.ambient matches 0 run particle dolphin ~ ~0.8 ~ 0.22 0.4 0.22 0 1 normal @a[scores={blue.particles=1..},distance=..64]
execute unless score @s blue.tr.ambient matches 1 run particle dolphin ~ ~0.9 ~ 0.22 0.4 0.22 0 1 normal @a[scores={blue.particles=2..},distance=..64]
execute if score #.swimming blue.misc matches 1 run particle dolphin ~ ~0.2 ~ 0.15 0.15 0.15 0 1 normal @a[scores={blue.particles=1..},distance=..64]
execute if block ~ ~ ~ water run function blue:tr/effects/tide/aquatic/in_water
execute if predicate blue:shared/raining unless biome ~ ~ ~ #blue:shared/no_rain positioned over ocean_floor at @s[dy=300] run function blue:tr/effects/tide/aquatic/in_rain
execute if items entity @s weapon.* conduit run function blue:tr/effects/tide/conduit
execute store success score #.temp blue.misc if items entity @s weapon trident
execute unless score #.temp blue.misc = @s blue.tr.fourth_data run function blue:tr/effects/tide/technique
execute if biome ~ ~ ~ #is_ocean if entity @s[y=0,dy=500] run function blue:tr/effects/tide/aquatic/in_ocean
execute if entity @s[predicate=blue:shared/is_sneaking,advancements={blue:tr/not_sneaking=true}] run function blue:tr/effects/tide/tap_sneak
execute if score @s blue.tr.ambient matches 1 as @e[tag=!blue.tr.tide.checked,type=trident,distance=..16] run function blue:tr/effects/tide/loyalty/check
execute if score #.60 blue.misc matches 30 if block ~ ~ ~ lava run function blue:tr/effects/tide/aquatic/lava
execute if score #.tide.recharge blue.misc matches 90 run return run scoreboard players reset @s blue.tr.primary_data
execute unless score @s blue.tr.third_data matches 10.. run scoreboard players add @s blue.tr.primary_data 1
execute if score @s blue.tr.third_data matches 9.. run scoreboard players reset @s blue.tr.primary_data
execute if score @s blue.tr.primary_data >= #.tide.recharge blue.misc run function blue:tr/effects/tide/aquatic/stack