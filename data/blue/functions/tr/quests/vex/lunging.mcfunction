scoreboard players set #.temp blue.misc -51234
execute if entity @s[tag=blue.tr.vex.isolated_lunge] run scoreboard players set #.temp blue.misc -51235
tag @s add blue.tr.current_tick
tag @e[type=vex,distance=..6] add blue.tr.current_tick
function blue:tr/effects/vex/lunge/active
tag @e[type=vex,distance=..6] remove blue.tr.current_tick
tag @s remove blue.tr.current_tick
scoreboard players reset #.temp blue.misc