function blue:tr/inv/unequip/scores
function blue:tr/inv/unequip/attributes
tag @s remove blue.tr.trim.ward
scoreboard players set @s blue.tr.damage_blocked 0
tag @s[tag=blue.tr.ward.stonewall] remove blue.tr.ward.stonewall
attribute @s knockback_resistance modifier remove blue:tr.trim
attribute @s explosion_knockback_resistance modifier remove blue:tr.trim