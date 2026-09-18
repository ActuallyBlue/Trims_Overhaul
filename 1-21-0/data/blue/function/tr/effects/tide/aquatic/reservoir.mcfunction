advancement revoke @s only blue:tr/ability/reservoir req
playsound entity.generic.swim player @a[distance=..20] ~ ~ ~ 0.5 2
scoreboard players add @s blue.tr.third_data 1
scoreboard players set @s blue.tr.primary_data -40
particle bubble_pop ~ ~1 ~ 0.3 0.6 0.3 0 24
function blue:tr/effects/tide/aquatic/display