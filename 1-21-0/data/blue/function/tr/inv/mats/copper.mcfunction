execute unless entity @s[tag=!blue.tr.trim.bolt,tag=!blue.tr.trim.shaper] run attribute @s[advancements={blue:tr/killed_wither=true}] generic.knockback_resistance modifier add blue:tr.set 0.16 add_value
attribute @s generic.knockback_resistance modifier add blue:tr.set 0.1 add_value
advancement grant @s[advancements={blue:tr/display/copper=false}] only blue:tr/display/copper
tag @s add blue.tr.mats.set