advancement revoke @s only blue:tr/ability/novelty req
execute anchored eyes rotated ~ 0 run particle spit ^ ^-0.2 ^0.5 ^ ^ ^1000000 0.0000001 0
playsound entity.llama.spit player @a[distance=..20] ~ ~ ~ 0.5 1.2
particle landing_honey ~ ~1 ~ 0.3 0.5 0.3 0 8
scoreboard players set @s blue.tr.primary_data -20
effect give @s regeneration 5 0 true
effect give @s saturation 3 0 true
effect give @s absorption 9 0