schedule function blue:tr/effects/tide/loyalty/loop 1t
execute on origin unless score @s blue.tr.third_data matches 1.. run return 0
execute on origin if score @s blue.tr.primary_cooldown matches 1.. run return 0
execute on origin if predicate blue:tr/hold_trident run return 0
particle splash ~ ~ ~ 0.1 0.1 0.1 0.1 4 force
execute if entity @s[tag=!blue.tr.made_particle,nbt={inGround:1b,DealtDamage:0b}] run function blue:tr/effects/tide/loyalty/particle
execute if data entity @s {DealtDamage:0b} run return 0
tag @s remove blue.tr.tide.owned
tag @s add blue.tr.tide.checked
execute if dimension the_nether if predicate blue:r/20c run function blue:tr/effects/tide/loyalty/fizzle
execute on origin run tag @s add blue.tr.current_tick
execute unless score #.tide.cancel blue.misc matches 1 if predicate blue:shared/in_water positioned ~ ~-0.7 ~ run function blue:tr/effects/tide/aquatic/burst/water
execute unless score #.tide.cancel blue.misc matches 1 positioned ~ ~-0.7 ~ run function blue:tr/effects/tide/aquatic/burst/normal
execute on origin run tag @s remove blue.tr.current_tick
scoreboard players reset #.tide.cancel blue.misc
execute on origin run function blue:tr/effects/tide/aquatic/display