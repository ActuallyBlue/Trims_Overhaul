execute positioned as @e[tag=blue.tr.wild.trap,type=marker,distance=..4,sort=nearest,limit=1] if block ~ ~2 ~ #flowers positioned ~ ~2 ~ run function blue:tr/effects/wild/trap/flower
damage @s 6 blue:tr/trap by @a[tag=blue.tr.current_tick,limit=1]
effect give @s nausea 10 100
effect give @s hunger 1 100 true
effect give @s slowness 9 1 true
effect give @s darkness 10 0 true
effect give @s mining_fatigue 8 0 true
effect give @s mining_fatigue 4 1 true
effect give @s mining_fatigue 3 2 true
scoreboard players remove @s blue.tr.combat 200
particle falling_spore_blossom ~ ~1 ~ 0.3 0.5 0.3 0.01 48
scoreboard players operation #.temp blue.misc = @s blue.id
tag @s add blue.tr.wild.cd
tp @s @s