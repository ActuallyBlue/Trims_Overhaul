particle dust 0.81 0.78 0.65 1 ~ ~0.75 ~ 0.2 0.3 0 0 8
scoreboard players set @s blue.tr.secondary_cooldown 30
tag @s remove blue.tr.vex.isolated
playsound entity.vex.ambient player @a[distance=..20] ~ ~ ~ 0.3 1
execute if predicate blue:shared/is_sneaking run return 0
playsound entity.vex.ambient player @a[distance=..20] ~ ~ ~ 0.7 1
playsound entity.vex.ambient player @a[distance=..20] ~ ~ ~ 0.8 1