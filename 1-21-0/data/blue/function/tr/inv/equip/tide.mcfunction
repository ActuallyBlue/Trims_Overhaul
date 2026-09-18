scoreboard players set @s blue.tr.current_trim 12
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.tide] blue.tr.current_trim 0
tag @s add blue.tr.trim.tide
function blue:tr/inv/equip/setup