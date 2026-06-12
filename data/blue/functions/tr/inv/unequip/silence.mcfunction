execute if score @s blue.tr.primary_data matches 1.. run effect give @s weakness 5 9
function blue:tr/inv/unequip/scores
function blue:tr/inv/unequip/attributes
tag @s remove blue.tr.trim.silence
team leave @s[team=blue.tr.silence]