scoreboard players reset #.temp blue.misc
execute on owner if entity @s[tag=blue.tr.current_tick] run scoreboard players set #.temp blue.misc -9663
execute unless score #.temp blue.misc matches -9663 run return fail
effect give @s regeneration infinite 0 true
effect give @s resistance infinite 1 true
effect give @s[type=!wolf,type=!cat,type=!parrot] resistance infinite 2 true
effect give @s[type=parrot] fire_resistance infinite 0 true
effect give @s[type=parrot] water_breathing infinite 0 true
effect give @s[type=wolf] strength infinite 1 true
effect give @s[type=wolf] speed infinite 0 true
effect give @s[type=cat] speed infinite 1 true
scoreboard players set @s blue.misc -721
tag @s add blue.tr.wild.tamed
execute positioned as @s run particle spore_blossom_air ~ ~0.5 ~ 0.4 0.4 0.4 0 32
execute positioned as @s run playsound entity.player.levelup player @a[distance=..20] ~ ~ ~ 0.5 1.5