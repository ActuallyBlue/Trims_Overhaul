scoreboard players set @s blue.tr.current_trim 11
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.spire] blue.tr.current_trim 0
tag @s add blue.tr.trim.spire
function blue:tr/inv/equip/setup