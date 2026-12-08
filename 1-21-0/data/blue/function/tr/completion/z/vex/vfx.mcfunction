tp @s ~ ~ ~ ~16 ~
execute if score #.temp blue.misc matches 25.. run particle white_smoke ~ ~ ~ 0.3 0.3 0.3 0.02 4 force
execute if score #.temp blue.misc matches 15 as @e[tag=blue.tr.completion.vex.sword,predicate=blue:shared/id_link,distance=..16,type=item_display,limit=3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1f,-6f,0f],scale:[1,1,1]}}
execute if score #.temp blue.misc matches 21 run return run function blue:tr/completion/z/vex/release
execute if score #.temp blue.misc matches 30 run return run playsound entity.vex.charge player @a[distance=..40] ~ ~ ~ 2 1.5
execute if score #.temp blue.misc matches 32.. facing entity @a[predicate=blue:shared/id_link,limit=1] feet run tp @s ^1 ^ ^0.6
execute if score #.temp blue.misc matches 32 run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{scale:[0.6f,0.6f,0.6f]}}
execute unless score #.temp blue.misc matches 45.. run return fail
execute if score #.temp blue.misc matches 80 run tp @a[predicate=blue:shared/id_link,limit=1]
execute unless entity @a[predicate=blue:shared/id_link,distance=..2,limit=1] run return fail
execute as @a[predicate=blue:shared/id_link,limit=1] at @s run function blue:tr/completion/z/vex/end
kill