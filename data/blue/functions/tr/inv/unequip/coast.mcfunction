function blue:tr/inv/unequip/scores
tag @s remove blue.tr.trim.coast
function blue:tr/inv/unequip/attributes
tag @s[tag=blue.tr.coast.propel] remove blue.tr.coast.propel
scoreboard players set @s[scores={blue.tr.secondary_cooldown=500..}] blue.tr.secondary_cooldown 30