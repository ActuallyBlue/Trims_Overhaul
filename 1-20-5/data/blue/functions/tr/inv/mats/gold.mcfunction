execute unless entity @s[tag=!blue.tr.trim.snout,tag=!blue.tr.trim.eye] run attribute @s[advancements={blue:tr/killed_wither=true}] generic.attack_speed modifier add b163102f-0-4-0-1 "blue:tr.set" 0.32 add_multiplied_total
attribute @s generic.attack_speed modifier add b163102f-0-4-0-1 "blue:tr.set" 0.2 add_multiplied_total
advancement grant @s[advancements={blue:tr/display/gold=false}] only blue:tr/display/gold
tag @s[scores={blue.tr.current_trim=10}] add blue.tr.mats.gold
tag @s add blue.tr.mats.set