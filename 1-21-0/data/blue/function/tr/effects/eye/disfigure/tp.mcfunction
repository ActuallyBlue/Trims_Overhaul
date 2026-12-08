particle reverse_portal ~ ~1 ~ 0.3 0.4 0.3 0.05 32
execute positioned as @s run particle reverse_portal ~ ~1 ~ 0.3 0.4 0.3 0.05 32
execute positioned as @s run playsound entity.enderman.teleport player @a[distance=..20] ~ ~ ~ 1 0.9
tp @s ~ ~ ~
execute positioned as @s run playsound entity.enderman.teleport player @a[distance=..20] ~ ~ ~ 1 0.9
effect give @s slow_falling 1 0 true