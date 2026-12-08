execute if score #.temp blue.misc matches ..17 if score #.2 blue.misc matches 0 run effect give @a[predicate=blue:shared/id_link,limit=1] glowing 1 0 true
execute if score #.temp blue.misc matches ..17 if score #.2 blue.misc matches 0 run playsound block.note_block.hat player @a[distance=..40] ~ ~ ~ 2 1.2
execute if score #.temp blue.misc matches ..17 if score #.2 blue.misc matches 1 run effect clear @a[predicate=blue:shared/id_link,limit=1] glowing
execute if score #.temp blue.misc matches 19..25 if score #.2 blue.misc matches 1 run particle poof ~ ~1 ~ 0.3 0.3 0.3 1.5 32
execute if score #.temp blue.misc matches 19..25 if score #.2 blue.misc matches 1 run particle smoke ~ ~1 ~ 0.3 0.3 0.3 1.25 48 force
execute if score #.temp blue.misc matches 19..25 if score #.2 blue.misc matches 1 run playsound entity.generic.explode player @a[distance=..40] ~ ~ ~ 2 0.8
execute if score #.temp blue.misc matches 18 run function blue:tr/completion/z/shaper/explode
execute if score #.temp blue.misc matches 19 as @e[tag=blue.tr.completion.shaper.far,predicate=blue:shared/id_link,distance=..24,type=block_display,limit=6] run data merge entity @s {start_interpolation:0,transformation:{left_rotation:[0.71f,0f,0f,0.71f],translation:[2.75f,6.25f,-0.75f],scale:[1.5f,1.5f,1.5f]}}
execute if score #.temp blue.misc matches 19 as @e[tag=blue.tr.completion.shaper.near,predicate=blue:shared/id_link,distance=..24,type=block_display,limit=6] run data merge entity @s {start_interpolation:0,transformation:{left_rotation:[0f,0f,0.71f,0.71f],translation:[2.55f,3.85f,-0.55f],scale:[1.1f,1.1f,1.1f]}}
execute if score #.temp blue.misc matches 25 as @e[tag=blue.tr.completion.shaper.far,predicate=blue:shared/id_link,distance=..24,type=block_display,limit=6] run data merge entity @s {start_interpolation:0,transformation:{left_rotation:[1,0,0,0],translation:[6.25f,8.25f,0.75f]}}
execute if score #.temp blue.misc matches 25 as @e[tag=blue.tr.completion.shaper.near,predicate=blue:shared/id_link,distance=..24,type=block_display,limit=6] run data merge entity @s {start_interpolation:0,transformation:{left_rotation:[0,0,1,0],translation:[4.45f,6.55f,-0.55f]}}
execute if score #.temp blue.misc matches 31 as @e[tag=blue.tr.completion.shaper.far,predicate=blue:shared/id_link,distance=..24,type=block_display,limit=6] run data merge entity @s {start_interpolation:0,transformation:{left_rotation:[0.71f,0f,0f,-0.71f],translation:[9.75f,4.75f,0.75f]}}
execute if score #.temp blue.misc matches 31 as @e[tag=blue.tr.completion.shaper.near,predicate=blue:shared/id_link,distance=..24,type=block_display,limit=6] run data merge entity @s {start_interpolation:0,transformation:{left_rotation:[0f,0f,0.71f,-0.71f],translation:[5.25f,4.95f,-0.55f]}}
execute if score #.temp blue.misc matches 37 as @e[tag=blue.tr.completion.shaper.far,predicate=blue:shared/id_link,distance=..24,type=block_display,limit=6] run data merge entity @s {start_interpolation:0,transformation:{left_rotation:[0,0,0,-1],translation:[13.25f,-1.45f,-0.75f],scale:[0.5f,0.5f,0.5f]}}
execute if score #.temp blue.misc matches 37 as @e[tag=blue.tr.completion.shaper.near,predicate=blue:shared/id_link,distance=..24,type=block_display,limit=6] run data merge entity @s {start_interpolation:0,transformation:{left_rotation:[0,0,0,-1],translation:[7.15f,-1.15f,-0.55f],scale:[0.5f,0.5f,0.5f]}}
execute unless score #.temp blue.misc matches 46.. run return 0
playsound block.stone.break player @a[distance=..40] ~ ~ ~ 2 0.6
particle poof ~ ~ ~ 4 0.1 4 0.05 40
kill @e[tag=blue.tr.completion.shaper,predicate=blue:shared/id_link]