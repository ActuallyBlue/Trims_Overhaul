particle white_smoke ~ ~0.75 ~ 0.2 0.3 0.2 0 8
scoreboard players set @s blue.tr.secondary_cooldown 30
tag @s remove blue.tr.vex.isolated
playsound entity.vex.ambient player @a[distance=..20] ~ ~ ~ 0.3 1
execute if predicate blue:shared/is_sneaking run return fail
playsound entity.vex.ambient player @a[distance=..20] ~ ~ ~ 0.7 1
playsound entity.vex.ambient player @a[distance=..20] ~ ~ ~ 0.8 1