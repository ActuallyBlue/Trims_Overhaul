particle dust 0.81 0.78 0.65 1 ~ ~0.8 ~ 0.2 0.3 0.2 0 1
execute if entity @s[tag=blue.tr.vex.isolated] run return 0
tag @s add blue.tr.vex.isolated
execute if score @s blue.tr.secondary_cooldown matches 1.. run return 0
particle dust 0.81 0.78 0.65 1 ~ ~0.75 ~ 0.2 0.3 0.2 0 24
effect give @s strength 1 1
effect give @s[type=vindicator] speed 1 1
effect give @s[type=!vindicator] speed 1 2
playsound entity.vex.ambient player @a[distance=..20] ~ ~ ~ 0.4 2
execute if predicate blue:shared/is_sneaking run return 0
playsound entity.vex.ambient player @a[distance=..20] ~ ~ ~ 0.8 2
playsound entity.vex.ambient player @a[distance=..20] ~ ~ ~ 0.9 2