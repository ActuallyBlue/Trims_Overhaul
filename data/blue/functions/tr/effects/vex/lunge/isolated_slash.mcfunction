particle sweep_attack ~ ~1 ~ 0.1 0.5 0.1 2.5 8
playsound entity.phantom.bite player @a ~ ~ ~ 1.25 0.9
execute if score #.temp blue.misc matches -51235..-51234 run function blue:tr/quests/vex/slash
execute if score #.temp blue.misc matches -51235..-51234 run return 0
execute as @a[tag=blue.tr.current_tick,limit=1] at @s run tp @s @s
scoreboard players set @a[tag=blue.tr.current_tick,limit=1] blue.tr.primary_data -100
damage @s 3 blue:tr/lunge by @a[tag=blue.tr.current_tick,limit=1]