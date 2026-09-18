playsound entity.player.splash player @a[distance=..20] ~ ~ ~ 0.5 2
scoreboard players add @s blue.tr.third_data 1
scoreboard players reset @s blue.tr.primary_data
particle bubble_pop ~ ~1 ~ 0.3 0.6 0.3 0 24
function blue:tr/effects/tide/aquatic/display