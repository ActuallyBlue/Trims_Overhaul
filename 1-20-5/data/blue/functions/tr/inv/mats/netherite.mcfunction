advancement grant @s[advancements={blue:tr/display/netherite=false}] only blue:tr/display/netherite
tag @s add blue.tr.mats.set
execute unless entity @s[tag=!blue.tr.trim.ward,tag=!blue.tr.trim.wayfinder] run attribute @s[advancements={blue:tr/killed_wither=true}] generic.armor_toughness modifier add b163102f-0-4-0-1 "blue:tr.set" 3.85 add_value
execute unless entity @s[tag=!blue.tr.trim.ward,tag=!blue.tr.trim.wayfinder] run attribute @s[advancements={blue:tr/killed_wither=true}] generic.armor modifier add b163102f-0-4-0-1 "blue:tr.set" 2.45 add_value
attribute @s generic.armor_toughness modifier add b163102f-0-4-0-1 "blue:tr.set" 2.75 add_value
attribute @s generic.armor modifier add b163102f-0-4-0-1 "blue:tr.set" 1.75 add_value