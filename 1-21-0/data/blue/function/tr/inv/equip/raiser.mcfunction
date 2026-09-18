scoreboard players set @s blue.tr.current_trim 5
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.raiser] blue.tr.current_trim 0
tag @s add blue.tr.trim.raiser
function blue:tr/inv/equip/setup
execute if score @s blue.tr.current_trim matches 5 run function blue:tr/effects/raiser/proficiency