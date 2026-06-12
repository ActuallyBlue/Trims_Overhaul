execute unless entity @s[tag=!blue.tr.trim.coast,tag=!blue.tr.trim.wild] run attribute @s[advancements={blue:tr/killed_wither=true}] luck modifier add blue:tr.set 4 add_value
attribute @s luck modifier add blue:tr.set 2.5 add_value
advancement grant @s[advancements={blue:tr/display/emerald=false}] only blue:tr/display/emerald
tag @s add blue.tr.mats.set