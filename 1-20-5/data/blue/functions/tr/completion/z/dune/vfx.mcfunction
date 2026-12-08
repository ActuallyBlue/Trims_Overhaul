tp @e[tag=blue.tr.completion.dune,predicate=blue:shared/id_link] ~ ~ ~
execute if score #.temp blue.misc matches 4..14 run particle falling_dust{block_state:sand} ~ ~1 ~ 2.5 1.5 2.5 0 18
execute if score #.temp blue.misc matches 16..26 run particle falling_dust{block_state:sand} ~ ~1 ~ 2 1.2 2 0 24
execute if score #.temp blue.misc matches 28..36 run particle falling_dust{block_state:sand} ~ ~1 ~ 1 1 1 0 30
execute if score #.temp blue.misc matches 28..36 run particle falling_dust{block_state:suspicious_sand} ~ ~1 ~ 1 1 1 0 10 force
execute if score #.temp blue.misc matches 2 as @e[tag=blue.tr.completion.dune.far,predicate=blue:shared/id_link,distance=..24,type=block_display,limit=8] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2f,0.9f,-0.1f],scale:[0,0,0]}}
execute if score #.temp blue.misc matches 2 run return run playsound item.brush.brushing.sand player @a[distance=..50] ~ ~ ~ 2.5 0.5
execute if score #.temp blue.misc matches 6 as @e[tag=blue.tr.completion.dune.mid,predicate=blue:shared/id_link,distance=..24,type=block_display,limit=8] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2f,0.9f,-0.1f],scale:[0,0,0]}}
execute if score #.temp blue.misc matches 10 as @e[tag=blue.tr.completion.dune.high,predicate=blue:shared/id_link,distance=..24,type=block_display,limit=8] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2f,0.9f,-0.1f],scale:[0,0,0]}}
execute if score #.temp blue.misc matches 10 run return run playsound item.brush.brushing.sand player @a[distance=..50] ~ ~ ~ 2.5 0.6
execute if score #.temp blue.misc matches 14 as @e[tag=blue.tr.completion.dune.close,predicate=blue:shared/id_link,distance=..24,type=block_display,limit=8] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2f,0.9f,-0.1f],scale:[0,0,0]}}
execute if score #.temp blue.misc matches 20 run return run playsound item.brush.brushing.sand player @a[distance=..50] ~ ~ ~ 2.5 0.7
execute if score #.temp blue.misc matches 24 run return run playsound block.suspicious_gravel.place player @a[distance=..40] ~ ~ ~ 2 0.6
execute if score #.temp blue.misc matches 30 run return run playsound item.brush.brushing.sand player @a[distance=..50] ~ ~ ~ 2.5 0.8
execute unless score #.temp blue.misc matches 33.. run return fail
execute as @a[predicate=blue:shared/id_link,limit=1] run function blue:tr/completion/dune
particle falling_dust{block_state:suspicious_sand} ~ ~1 ~ 1.5 1 1.5 0 150 force
playsound item.brush.brushing.sand.complete player @a[distance=..40] ~ ~ ~ 2 0.5
particle falling_dust{block_state:sand} ~ ~1 ~ 2.5 1.5 2.5 0 380 force
playsound block.suspicious_gravel.place player @a[distance=..40] ~ ~ ~ 2 0.4
playsound block.suspicious_gravel.place player @a[distance=..40] ~ ~ ~ 2 0.4
particle block{block_state:sand} ~ ~1 ~ 0.3 0.3 0.3 1.2 240
playsound entity.generic.explode player @a[distance=..40] ~ ~ ~ 2 0.5
particle cloud ~ ~1 ~ 0.3 0.3 0.3 0.3 120
particle poof ~ ~1 ~ 0.3 0.3 0.3 0.5 90
kill @e[tag=blue.tr.completion.dune,predicate=blue:shared/id_link]