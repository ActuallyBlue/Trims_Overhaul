scoreboard players set @s blue.tr.current_trim 13
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.vex] blue.tr.current_trim 0
tag @s add blue.tr.trim.vex
function blue:tr/inv/equip/setup
scoreboard players set @s[scores={blue.tr.current_trim=13}] blue.tr.fourth_data 20