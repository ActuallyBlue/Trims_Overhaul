scoreboard players set @s blue.tr.current_trim 11
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.spire] blue.tr.current_trim 0
execute if score @s blue.tr.current_trim matches 11 run particle witch ~ ~0.9 ~ 0.4 0.4 0.4 0 6
tag @s add blue.tr.trim.spire
function blue:tr/inv/equip/setup
scoreboard players operation @s[scores={blue.tr.current_trim=10}] blue.tr.primary_data = @s blue.tr.primary_cooldown
scoreboard players operation @s[scores={blue.tr.current_trim=10,blue.tr.primary_data=1..}] blue.tr.primary_data *= #-1 blue.misc