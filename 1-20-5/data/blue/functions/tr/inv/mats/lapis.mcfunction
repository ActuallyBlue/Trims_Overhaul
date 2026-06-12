execute unless entity @s[tag=!blue.tr.trim.raiser,tag=!blue.tr.trim.tide] run attribute @s[advancements={blue:tr/killed_wither=true}] generic.movement_speed modifier add b163102f-0-4-0-1 "blue:tr.set" 0.02 add_value
attribute @s generic.movement_speed modifier add b163102f-0-4-0-1 "blue:tr.set" 0.0125 add_value
advancement grant @s[advancements={blue:tr/display/lapis=false}] only blue:tr/display/lapis
tag @s add blue.tr.mats.set