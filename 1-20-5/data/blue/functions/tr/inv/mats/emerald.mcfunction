execute unless entity @s[tag=!blue.tr.trim.coast,tag=!blue.tr.trim.wild] run attribute @s[advancements={blue:tr/killed_wither=true}] generic.luck modifier add b163102f-0-4-0-1 "blue:tr.set" 4 add_value
attribute @s generic.luck modifier add b163102f-0-4-0-1 "blue:tr.set" 2.5 add_value
advancement grant @s[advancements={blue:tr/display/emerald=false}] only blue:tr/display/emerald
tag @s add blue.tr.mats.set