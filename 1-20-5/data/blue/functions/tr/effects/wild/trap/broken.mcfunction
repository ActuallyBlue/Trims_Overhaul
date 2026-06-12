playsound block.weeping_vines.break block @a[distance=..9] ~ ~ ~ 5 0.5
particle block{block_state:"minecraft:tall_grass"} ~ ~0.3 ~ 0.35 0.35 0.35 0 100 force
effect give @p[distance=..3,tag=!blue.tr.current_tick] glowing 1 0 true
scoreboard players remove @a[tag=blue.tr.current_tick,limit=1] blue.tr.secondary_data 1
kill