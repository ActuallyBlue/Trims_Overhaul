execute as @e[tag=blue.tr.current_tick,type=vindicator,distance=..9,limit=1] run tp @s @s
scoreboard players set @e[tag=blue.tr.current_tick,type=vindicator,distance=..9,limit=1] blue.tr.primary_data -100
execute if score #.temp blue.misc matches -51235 run damage @s 3 blue:tr/lunge by @e[tag=blue.tr.current_tick,type=vindicator,distance=..9,limit=1]
execute if score #.temp blue.misc matches -51234 run damage @s 2 blue:tr/lunge by @e[tag=blue.tr.current_tick,type=vindicator,distance=..9,limit=1]