scoreboard players operation @s blue.tr.primary_cooldown = @s blue.tr.primary_data
scoreboard players operation @s[scores={blue.tr.primary_cooldown=..-1}] blue.tr.primary_cooldown *= #-1 blue.misc
advancement revoke @s only blue:tr/tags not_sneaking
function blue:tr/effects/display_primary_cooldown