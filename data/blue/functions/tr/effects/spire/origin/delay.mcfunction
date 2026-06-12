tag @s remove blue.tr.spire.breath_cooldown
execute store success score #.temp blue.misc if dimension the_end
execute if score #.temp blue.misc matches 1 run function blue:tr/effects/spire/origin/in_end
execute if score #.temp blue.misc matches 1 if entity @s[tag=blue.tr.spire.origin] run return 0
execute if score #.temp blue.misc matches 0 unless entity @s[tag=blue.tr.spire.origin] run return 0
particle end_rod ~ ~1 ~ 0.4 0.6 0.4 0.1 16
execute if score #.temp blue.misc matches 1 run attribute @s generic.attack_damage modifier add b163102f-0-5-0-1 "blue:tr.trim" 1.5 add
execute if score #.temp blue.misc matches 1 run attribute @s generic.armor modifier add b163102f-0-5-0-1 "blue:tr.trim" 4 add
execute if score #.temp blue.misc matches 1 run tag @s add blue.tr.spire.origin
execute if score #.temp blue.misc matches 1 run return 0
attribute @s generic.attack_damage modifier remove b163102f-0-5-0-1
attribute @s generic.armor modifier remove b163102f-0-5-0-1
tag @s remove blue.tr.spire.origin