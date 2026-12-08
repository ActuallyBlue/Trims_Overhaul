particle electric_spark ~ ~1 ~ 0.3 0.4 0.3 0.1 12
effect give @s haste 5 0
effect give @s speed 4 0
execute if score #.electrified blue.misc matches 1 run effect give @s speed 6 1
tag @s add blue.tr.hit