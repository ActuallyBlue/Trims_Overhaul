execute store result score #.temp0 blue.misc run data get storage blue:trims logs.temp[0].time
execute store result storage blue:trims logs.time int -1 run scoreboard players operation #.temp0 blue.misc -= #.temp blue.misc
execute if data storage blue:trims log_display run function blue:tr/debug/logs/z/compare
execute unless data storage blue:trims logs.temp[0].skip_display run tellraw @s {"translate":"blue.tr.logs.unlocks","fallback":"%s unlocked %s objective %s minutes ago","color":"gray","with":[{"storage":"blue:trims","nbt":"logs.temp[0].user","color":"white","interpret":true},{"storage":"blue:trims","nbt":"logs.temp[0].trim","extra":["'s"],"interpret":true},{"storage":"blue:trims","nbt":"logs.time","color":"white","plain":true}]}
data remove storage blue:trims logs.temp[0]
execute if data storage blue:trims logs.temp[0] run function blue:tr/debug/logs/z/ul