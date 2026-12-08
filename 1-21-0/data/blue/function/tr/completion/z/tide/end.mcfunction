tag @s add blue.tr.current_tick
function blue:tr/effects/tide/aquatic/burst/water
scoreboard players reset @s blue.tr.primary_cooldown
tag @s remove blue.tr.current_tick
function blue:tr/completion/tide
particle bubble ~ ~0.6 ~ 0 0 0 4 256