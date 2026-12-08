scoreboard players set @s blue.tr.current_trim 13
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.vex] blue.tr.current_trim 0
execute if score @s blue.tr.current_trim matches 13 run particle crit ~ ~1.1 ~ 0.4 0.4 0.4 0.06 9
tag @s add blue.tr.trim.vex
function blue:tr/inv/equip/setup
scoreboard players set @s[scores={blue.tr.current_trim=13}] blue.tr.fourth_data 20
scoreboard players operation @s[scores={blue.tr.current_trim=13}] blue.tr.primary_data = @s blue.tr.primary_cooldown
scoreboard players operation @s[scores={blue.tr.current_trim=13,blue.tr.primary_data=1..}] blue.tr.primary_data *= #-1 blue.misc