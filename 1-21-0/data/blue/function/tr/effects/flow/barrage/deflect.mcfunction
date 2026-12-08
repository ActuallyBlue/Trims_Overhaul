execute store result storage blue:trims temp.Motion[0] double -0.75 run data get storage blue:shared Pos[0]
execute store result storage blue:trims temp.Motion[1] double -0.75 run data get storage blue:shared Pos[1]
execute store result storage blue:trims temp.Motion[2] double -0.75 run data get storage blue:shared Pos[2]
scoreboard players add @a[tag=blue.tr.current_tick,distance=..9,limit=1] blue.tr.primary_data 8
scoreboard players add @a[tag=blue.tr.current_tick,distance=..9,limit=1] blue.tr.trophy_data 1
execute as @a[tag=blue.tr.current_tick,scores={blue.tr.trophy_data=16..},advancements={blue:tr/tags={flow_trophy=false}},distance=..9,limit=1] run function blue:tr/effects/give_trophy