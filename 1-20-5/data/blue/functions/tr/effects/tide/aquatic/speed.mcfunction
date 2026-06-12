attribute @s[tag=blue.tr.tide.in_rain] generic.movement_speed modifier add b163102f-0-5-0-1 "blue:tr.trim" 0.09 add_multiplied_total
attribute @s[tag=!blue.tr.tide.in_rain] generic.movement_speed modifier remove b163102f-0-5-0-1
schedule function blue:tr/effects/tide/aquatic/check_rain 1t
tag @s remove blue.tr.tide.in_rain