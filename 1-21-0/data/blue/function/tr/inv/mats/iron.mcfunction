execute unless entity @s[tag=!blue.tr.trim.dune,tag=!blue.tr.trim.flow] run attribute @s[advancements={blue:tr/killed_wither=true}] generic.armor modifier add blue:tr.set 4 add_value
attribute @s generic.armor modifier add blue:tr.set 2.5 add_value
advancement grant @s[advancements={blue:tr/display/iron=false}] only blue:tr/display/iron
tag @s add blue.tr.mats.set