scoreboard players set @s blue.tr.current_trim 15
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.wayfinder] blue.tr.current_trim 0
execute if score @s blue.tr.current_trim matches 15 run particle enchant ~ ~1.1 ~ 0.3 0.5 0.3 0.5 16
tag @s add blue.tr.trim.wayfinder
function blue:tr/inv/equip/setup