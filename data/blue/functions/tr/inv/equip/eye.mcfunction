scoreboard players set @s blue.tr.current_trim 3
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.eye] blue.tr.current_trim 0
tag @s add blue.tr.trim.eye
function blue:tr/inv/equip/setup
scoreboard objectives add blue.tr.fear dummy
scoreboard objectives add blue.tr.used_pearl used:ender_pearl
scoreboard players set #60 blue.misc 60