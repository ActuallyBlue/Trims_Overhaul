scoreboard players set @s blue.tr.current_trim 4
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.host] blue.tr.current_trim 0
tag @s add blue.tr.trim.host
function blue:tr/inv/equip/setup
scoreboard players operation #.temp blue.misc = #.20 blue.misc
scoreboard players set #.20 blue.misc 5
execute if score @s blue.tr.current_trim matches 4 run function blue:tr/effects/host/main
scoreboard players operation #.20 blue.misc = #.temp blue.misc