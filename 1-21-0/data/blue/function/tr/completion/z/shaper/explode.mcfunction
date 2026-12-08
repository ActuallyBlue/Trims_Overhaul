particle poof ~ ~1 ~ 0.3 0.3 0.3 1 80
particle lava ~ ~1 ~ 0.3 0.2 0.3 0 8 force
particle smoke ~ ~1 ~ 0.3 0.2 0.3 0.1 80
particle falling_dust{block_state:cobblestone} ~ ~1 ~ 1 1.25 1 0 100
particle dust_pillar{block_state:cobblestone} ~ ~ ~ 2 0 2 0.3 80 force
playsound block.stone.break player @a[distance=..40] ~ ~ ~ 2 0.5
playsound entity.generic.explode player @a[distance=..64] ~ ~ ~ 3 0.6
playsound entity.generic.explode player @a[distance=..64] ~ ~ ~ 3 0.6
playsound entity.wither.break_block player @a[distance=..20] ~ ~ ~ 0.75 0.5
playsound entity.dragon_fireball.explode player @a[distance=..40] ~ ~ ~ 2 0.8
effect give @a[predicate=blue:shared/id_link,limit=1] glowing 1 0 true
tp @e[tag=blue.tr.completion.shaper,predicate=blue:shared/id_link] ~ ~ ~
execute as @a[predicate=blue:shared/id_link,limit=1] run function blue:tr/completion/shaper