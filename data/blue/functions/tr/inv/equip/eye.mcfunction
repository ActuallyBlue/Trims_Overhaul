scoreboard players set @s blue.tr.current_trim 3
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.eye] blue.tr.current_trim 0
execute if score @s blue.tr.current_trim matches 3 run particle glow ~ ~0.9 ~ 0.4 0.4 0.4 99 12
tag @s add blue.tr.trim.eye
function blue:tr/inv/equip/setup
scoreboard objectives add blue.tr.fear dummy
scoreboard objectives add blue.tr.used_pearl used:ender_pearl
scoreboard players set #60 blue.misc 60