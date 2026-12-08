execute if score #.temp blue.misc matches 10..41 if score #.2 blue.misc matches 0 as @e[tag=blue.tr.completion.snout,tag=!blue.tr.completion.snout.locked,predicate=blue:shared/id_link,type=text_display] positioned as @s run function blue:tr/completion/z/snout/spin
execute if score #.temp blue.misc matches 10..41 if score #.2 blue.misc matches 0 run playsound block.note_block.hat player @a[distance=..40] ~ ~ ~ 2 1.2
execute if score #.temp blue.misc matches 2 as @e[tag=blue.tr.completion.snout,predicate=blue:shared/id_link,distance=..9,type=text_display,limit=3] run data merge entity @s {start_interpolation:0,transformation:{scale:[8,8,8]}}
execute if score #.temp blue.misc matches 2 run return run playsound block.note_block.chime player @a[distance=..40] ~ ~ ~ 2 0.9
execute if score #.temp blue.misc matches 26 run playsound block.note_block.bell player @a[distance=..40] ~ ~ ~ 2 1
execute if score #.temp blue.misc matches 26 as @e[tag=blue.tr.completion.snout.left,predicate=blue:shared/id_link,distance=..9,type=text_display,limit=1] positioned as @s run return run function blue:tr/completion/z/snout/lock
execute if score #.temp blue.misc matches 34 run playsound block.note_block.bell player @a[distance=..40] ~ ~ ~ 2 1.2
execute if score #.temp blue.misc matches 34 run return run function blue:tr/completion/z/snout/lock
execute if score #.temp blue.misc matches 42 run playsound block.note_block.bell player @a[distance=..40] ~ ~ ~ 2 1.5
execute if score #.temp blue.misc matches 42 as @e[tag=blue.tr.completion.snout.right,predicate=blue:shared/id_link,distance=..9,type=text_display,limit=1] positioned as @s run return run function blue:tr/completion/z/snout/lock
execute if score #.temp blue.misc matches 48 as @e[tag=blue.tr.completion.snout,predicate=blue:shared/id_link,distance=..9,type=text_display,limit=3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{scale:[10,10,10]}}
execute if score #.temp blue.misc matches 48 run particle item{item:gold_block} ~ ~2 ~ 2 1.5 2 0.2 100
execute if score #.temp blue.misc matches 48 run playsound entity.piglin.celebrate player @a[distance=..40] ~ ~ ~ 2 1
execute if score #.temp blue.misc matches 48 run return run playsound entity.piglin.celebrate player @a[distance=..40] ~ ~ ~ 2 1
execute if score #.temp blue.misc matches 51.. positioned as @a[predicate=blue:shared/id_link,distance=..128,limit=1] run tp @e[tag=blue.tr.completion.snout,predicate=blue:shared/id_link,distance=..32,type=text_display,limit=3] ~ ~1.4 ~
execute if score #.temp blue.misc matches 51 at @s as @e[tag=blue.tr.completion.snout,predicate=blue:shared/id_link,distance=..9,type=text_display,limit=3] run data merge entity @s {start_interpolation:0,interpolation_duration:16,transformation:{scale:[0,0,0]}}
execute if score #.temp blue.misc matches 51 run return run playsound entity.item.pickup player @a[distance=..40] ~ ~ ~ 2 1.6
execute unless score #.temp blue.misc matches 66.. run return fail
execute as @a[predicate=blue:shared/id_link,limit=1] run function blue:tr/completion/snout
particle item{item:gold_block} ~ ~0.2 ~ 0.3 0.3 0.3 0.5 140 force
particle falling_dust{block_state:gold_block} ~ ~1 ~ 2 2.5 2 0 300
particle falling_dust{block_state:gold_block} ~ ~2.5 ~ 2 1 2 0 100
playsound entity.villager.work_toolsmith player @a[distance=..40] ~ ~ ~ 2 0.5
playsound entity.player.levelup player @a[distance=..40] ~ ~ ~ 2 1
playsound entity.player.levelup player @a[distance=..40] ~ ~ ~ 2 1
playsound block.note_block.bell player @a[distance=..40] ~ ~ ~ 2 2
particle crit ~ ~0.2 ~ 0.3 0.3 0.3 1.6 64
particle wax_on ~ ~ ~ 2 2 2 0.5 128 force
kill @e[tag=blue.tr.completion.snout,predicate=blue:shared/id_link,type=text_display]