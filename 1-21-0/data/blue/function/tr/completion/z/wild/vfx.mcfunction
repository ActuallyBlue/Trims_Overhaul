execute if score #.temp blue.misc matches 6 run playsound block.azalea_leaves.place player @a[distance=..40] ~ ~ ~ 2 0.8
execute if score #.temp blue.misc matches 6 run return run function blue:tr/completion/z/wild/bloom
execute if score #.temp blue.misc matches 10 run return run playsound entity.fox.ambient player @a[distance=..40] ~ ~ ~ 2 1
execute if score #.temp blue.misc matches 12 run playsound block.azalea_leaves.place player @a[distance=..40] ~ ~ ~ 2 1
execute if score #.temp blue.misc matches 12 run return run function blue:tr/completion/z/wild/bloom
execute if score #.temp blue.misc matches 16 run return run playsound entity.horse.ambient player @a[distance=..40] ~ ~ ~ 2 1
execute if score #.temp blue.misc matches 18 run playsound block.azalea_leaves.place player @a[distance=..40] ~ ~ ~ 2 1.2
execute if score #.temp blue.misc matches 18 run return run function blue:tr/completion/z/wild/bloom
execute unless score #.temp blue.misc matches 24.. run return fail
execute as @a[predicate=blue:shared/id_link,limit=1] run function blue:tr/completion/wild
particle falling_spore_blossom ~ ~4 ~ 9 1.5 9 0 110
kill