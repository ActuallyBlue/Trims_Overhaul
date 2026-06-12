execute store result storage blue:trims flow.Motion[0] double -0.75 run data get storage blue:trims flow.m[0]
execute store result storage blue:trims flow.Motion[1] double -0.75 run data get storage blue:trims flow.m[1]
execute store result storage blue:trims flow.Motion[2] double -0.75 run data get storage blue:trims flow.m[2]
scoreboard players add @a[tag=blue.tr.current_tick,distance=..9,limit=1] blue.tr.primary_data 5