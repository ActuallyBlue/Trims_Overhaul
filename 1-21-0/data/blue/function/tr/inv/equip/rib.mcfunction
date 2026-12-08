scoreboard players set @s blue.tr.current_trim 6
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.rib] blue.tr.current_trim 0
execute if score @s blue.tr.current_trim matches 6 run particle small_flame ~ ~1 ~ 0.4 0.4 0.4 0.01 8
tag @s add blue.tr.trim.rib
function blue:tr/inv/equip/setup