scoreboard players set @s blue.tr.current_trim 8
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.shaper] blue.tr.current_trim 0
tag @s add blue.tr.trim.shaper
function blue:tr/inv/equip/setup
tag @s remove blue.tr.shaper.falling