effect give @s slow_falling 1 0 true
execute positioned over motion_blocking run tp @s ~ ~10 ~
spreadplayers ~ ~ 0 3 false @s
execute if score @s blue.tr.secondary_cooldown matches 1.. run return 0
scoreboard players set @s blue.tr.secondary_cooldown 60
execute positioned as @s run particle enchant ~ ~1.5 ~ 0.35 1.5 0.35 0.2 200 force
execute positioned as @s run particle enchant ~ ~6 ~ 0 5 0 0.2 128 force
execute positioned as @s run playsound item.totem.use player @a[distance=..20] ~ ~ ~ 1 2
playsound item.totem.use player @a[distance=..60] ~ ~ ~ 3 2
particle enchant ~ ~7.25 ~ 0.35 5 0.35 0.2 256