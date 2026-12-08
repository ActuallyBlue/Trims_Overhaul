scoreboard players operation @s[scores={blue.tr.primary_data=..-1}] blue.tr.primary_cooldown = @s blue.tr.primary_data
scoreboard players operation @s blue.tr.primary_cooldown *= #-1 blue.misc
function blue:tr/inv/unequip/scores
tag @s remove blue.tr.trim.spire
function blue:tr/inv/unequip/attributes
execute if predicate blue:tr/aperture_res run effect clear @s resistance
tag @s[tag=blue.tr.spire.origin] remove blue.tr.spire.origin