scoreboard players set #.temp blue.misc 0
function blue:tr/effects/ward/stonewall
function blue:tr/inv/unequip/scores
function blue:tr/inv/unequip/attributes
tag @s remove blue.tr.trim.ward
scoreboard players set @s blue.tr.damage_blocked 0
tag @s[tag=blue.tr.ward.stonewall] remove blue.tr.ward.stonewall