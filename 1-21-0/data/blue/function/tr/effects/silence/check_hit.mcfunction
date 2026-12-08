execute on attacker if entity @s[tag=blue.tr.temp] run scoreboard players set #.temp0 blue.misc -19
execute unless score #.temp0 blue.misc matches -19 run return fail
playsound entity.warden.attack_impact player @a[distance=..16] ~ ~ ~ 1 2
playsound entity.warden.attack_impact player @a[distance=..16] ~ ~ ~ 1 2
particle sculk_soul ~ ~1.5 ~ 0.6 0.7 0.6 0.1 64
tag @s add blue.tr.silence.was_hit
effect give @s strength 5 0 true
effect give @s speed 3 0
team leave @s[team=blue.tr.silence]