execute unless score @s blue.tr.secondary_cooldown matches 1.. positioned over motion_blocking positioned ~ ~20 ~ if entity @s[dy=128] run function blue:tr/effects/tide/aquatic/burst/tidal_surge
execute unless score #.tide.cancel blue.misc matches 1 if predicate blue:shared/in_water run function blue:tr/effects/tide/aquatic/burst/water
execute unless score #.tide.cancel blue.misc matches 1 run function blue:tr/effects/tide/aquatic/burst/normal
scoreboard players reset #.tide.cancel blue.misc
function blue:tr/effects/tide/aquatic/display