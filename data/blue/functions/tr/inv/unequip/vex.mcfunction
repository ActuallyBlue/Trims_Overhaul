scoreboard players operation @s[scores={blue.tr.primary_data=..-1}] blue.tr.primary_cooldown = @s blue.tr.primary_data
scoreboard players operation @s blue.tr.primary_cooldown *= #-1 blue.misc
function blue:tr/inv/unequip/scores
tag @s remove blue.tr.trim.vex
tag @s[tag=blue.tr.vex.isolated_lunge] remove blue.tr.vex.isolated_lunge
tag @s[tag=blue.tr.vex.isolated] remove blue.tr.vex.isolated