execute if score @s blue.id = #.link blue.id run return run function blue:tr/effects/bolt/conduct/user
execute if entity @s[tag=blue.tr.trusted_player] run return run effect give @s speed 4 0
tag @s add blue.tr.hit
effect give @s nausea 4 0 true
execute unless score #.electrified blue.misc matches 1 run damage @s 0.05 lightning_bolt
execute if score #.electrified blue.misc matches 1 run damage @s 5 lightning_bolt
particle electric_spark ~ ~1 ~ 0.1 0.5 0.1 0.5 12
execute if entity @s[tag=global.no_rotate] run return fail
execute store result score #.temp blue.misc run random value 1..4
execute if score #.temp blue.misc matches 1 run tp @s ~ ~ ~ ~ ~10
execute if score #.temp blue.misc matches 2 run tp @s ~ ~ ~ ~ ~20
execute if score #.temp blue.misc matches 3 run tp @s ~ ~ ~ ~ ~-10
execute if score #.temp blue.misc matches 4 run tp @s ~ ~ ~ ~ ~-20
execute store result score #.temp blue.misc run random value 1..4
execute if score #.temp blue.misc matches 1 run return run tp @s ~ ~ ~ ~60 ~
execute if score #.temp blue.misc matches 2 run return run tp @s ~ ~ ~ ~120 ~
execute if score #.temp blue.misc matches 3 run return run tp @s ~ ~ ~ ~180 ~
execute if score #.temp blue.misc matches 4 run tp @s ~ ~ ~ ~240 ~