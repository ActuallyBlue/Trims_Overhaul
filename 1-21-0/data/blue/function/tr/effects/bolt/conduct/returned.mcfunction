particle electric_spark ~ ~1 ~ 0.3 0.4 0.3 0.1 12
execute unless score #.electrified blue.misc matches 1 run effect give @s[tag=!blue.tr.hit] haste 3 0
execute unless score #.electrified blue.misc matches 1 run effect give @s[tag=!blue.tr.hit] speed 2 0
execute if score #.electrified blue.misc matches 1 run effect give @s[tag=!blue.tr.hit] haste 6 2
execute if score #.electrified blue.misc matches 1 run effect give @s[tag=!blue.tr.hit] speed 4 2
execute if score #.electrified blue.misc matches 1 if entity @s[tag=!blue.tr.hit] run function blue:tr/effects/bolt/effects {saturation:1,duration:10,volume:0,particles:16,speed:0.3}
tag @s add blue.tr.hit