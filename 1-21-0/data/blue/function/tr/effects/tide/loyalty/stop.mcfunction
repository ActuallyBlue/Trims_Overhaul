tp @s @s
tag @s remove blue.tr.tide.owned
tag @s add blue.tr.tide.checked
data modify entity @s DealtDamage set value 1b
execute on origin unless score @s blue.tr.primary_cooldown matches 1.. if score @s blue.tr.third_data matches 1.. run scoreboard players set #.temp blue.misc -5117
execute unless score #.temp blue.misc matches -5117 run return fail
scoreboard players reset #.temp blue.misc
execute if dimension the_nether if predicate blue:r/20c run return run function blue:tr/effects/tide/loyalty/fizzle
execute unless score #.tide.cancel blue.misc matches 1 if predicate blue:shared/in_water positioned ~ ~-0.7 ~ run function blue:tr/effects/tide/aquatic/burst/water
execute unless score #.tide.cancel blue.misc matches 1 positioned ~ ~-0.7 ~ run function blue:tr/effects/tide/aquatic/burst/normal
scoreboard players reset #.tide.cancel blue.misc
execute on origin run function blue:tr/effects/tide/aquatic/display