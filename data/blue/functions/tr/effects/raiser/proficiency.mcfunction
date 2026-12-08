execute if score #.60 blue.misc matches 15 run xp add @s[level=19..] 1
execute if score #.60 blue.misc matches 15 run xp add @s[level=20..40] 1
execute if entity @s[advancements={blue:tr/tags={tutorial_piercer=false}},predicate=blue:tr/raiser_charge] unless entity @s[scores={blue.tr.combat=..400},level=20..] run function blue:tr/effects/raiser/piercer/tutorial
execute store result score #.temp blue.misc run xp query @s levels
execute if score #.temp blue.misc = @s blue.tr.secondary_data run return 0
scoreboard players operation @s blue.tr.secondary_data = #.temp blue.misc
particle totem_of_undying ~ ~1 ~ 0.3 0.4 0.3 0.1 2
attribute @s generic.movement_speed modifier remove b163102f-0-5-0-1
attribute @s generic.attack_speed modifier remove b163102f-0-5-0-1
attribute @s generic.attack_damage modifier remove b163102f-0-5-0-1
execute if entity @s[level=..19] run return 0
execute if entity @s[level=20..40] run function blue:tr/effects/raiser/tier1
execute if entity @s[level=41..60] run function blue:tr/effects/raiser/tier2
execute if entity @s[level=61..80] run function blue:tr/effects/raiser/tier3
execute if entity @s[level=81..100] run function blue:tr/effects/raiser/tier4
execute if entity @s[level=101..] run function blue:tr/effects/raiser/tier5