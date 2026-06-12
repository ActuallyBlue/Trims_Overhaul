execute unless entity @s[tag=!blue.tr.trim.host,tag=!blue.tr.trim.rib] run attribute @s[advancements={blue:tr/killed_wither=true}] generic.max_health modifier add b163102f-0-4-0-1 "blue:tr.set" 4.8 add_value
attribute @s generic.max_health modifier add b163102f-0-4-0-1 "blue:tr.set" 3 add_value
advancement grant @s[advancements={blue:tr/display/redstone=false}] only blue:tr/display/redstone
tag @s add blue.tr.mats.set