execute if score @s blue.tr.primary_data matches 1.. run effect give @s weakness 7 9
function blue:tr/inv/unequip/scores
tag @s remove blue.tr.trim.silence
function blue:tr/inv/unequip/attributes
team leave @s[team=blue.tr.silence]