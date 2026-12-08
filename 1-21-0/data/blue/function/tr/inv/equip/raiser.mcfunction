scoreboard players set @s blue.tr.current_trim 5
execute if score #.tr.ownership_system blue.config matches 1 run scoreboard players set @s[tag=!blue.tr.raiser] blue.tr.current_trim 0
execute if score @s blue.tr.current_trim matches 5 run particle effect ~ ~0.8 ~ 0.4 0.45 0.4 0 10
tag @s add blue.tr.trim.raiser
function blue:tr/inv/equip/setup
execute if score @s blue.tr.current_trim matches 5 run function blue:tr/effects/raiser/proficiency