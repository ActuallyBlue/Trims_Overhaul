function blue:tr/inv/unequip/scores
tag @s remove blue.tr.trim.ward
function blue:tr/inv/unequip/attributes
scoreboard players set @s blue.tr.damage_blocked 0
tag @s[tag=blue.tr.ward.stonewall] remove blue.tr.ward.stonewall
attribute @s generic.knockback_resistance modifier remove blue:tr.trim
attribute @s generic.explosion_knockback_resistance modifier remove blue:tr.trim