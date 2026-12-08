execute at @a[predicate=blue:shared/id_link,limit=1] positioned ~ ~14.5 ~ positioned ^ ^1 ^3 rotated as @a[predicate=blue:shared/id_link,distance=..32,limit=1] run tp @s ~ ~ ~ ~ 0
execute if score #.temp blue.misc matches 4..9 run particle cloud ~ ~-6 ~ 1.3 5 1.3 0.02 12 force
execute if score #.temp blue.misc matches 4..9 run particle trial_spawner_detection_ominous ~ ~-6 ~ 2.2 5.5 2.2 0 48
execute if score #.temp blue.misc matches 3 run return run data merge entity @s {start_interpolation:0,transformation:{translation:[0f,-11.5f,0f],scale:[9,9,9]}}
execute if score #.temp blue.misc matches 11 run function blue:tr/completion/z/flow/slam
execute if score #.temp blue.misc matches 13 run return run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-12.5f,0f]}}
execute if score #.temp blue.misc matches 18 run return run data merge entity @s {start_interpolation:0,transformation:{scale:[0,0,0],translation:[0,-16,0]}}
execute if score #.temp blue.misc matches 23.. run kill