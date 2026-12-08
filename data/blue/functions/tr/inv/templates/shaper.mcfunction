execute at @s[advancements={blue:tr/tags={unlocked_shaper=false}}] run function blue:tr/inv/templates/unlock/shaper
execute if entity @s[tag=blue.tr.shaper] run return 0
execute if score #.tr.objective_type blue.config matches 3 unless score #.tr.limit_owned_trims blue.config matches 1.. if score #.tr.shaper_completed blue.config matches 0 if entity @s[advancements={blue:tr/blacklist={shaper=false}}] run function blue:tr/completion/shaper
execute if score #.tr.objective_type blue.config matches 3 if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=false}}] if score #.tr.shaper_completed blue.config matches 0 if entity @s[advancements={blue:tr/blacklist={shaper=false}}] run function blue:tr/completion/shaper
execute if score #.tr.template_clearing blue.config matches 0 run return 0
execute store result score #.templates_temp blue.misc run clear @s shaper_armor_trim_smithing_template{blue:{tr:{template:1b}}}
clear @s shaper_armor_trim_smithing_template
execute if score #.templates_temp blue.misc matches 0 run return 0
scoreboard players operation #.template_loot blue.misc = #.templates_temp blue.misc
execute store result score #.templates_temp blue.misc run loot give @p[tag=blue.tr.shaper] loot blue:tr/shaper
execute if score #.templates_temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:shaper_armor_trim_smithing_template",Count:1}
execute if score #.templates_temp blue.misc matches 0 run data modify storage blue:trims stored_items[-1].player_id set from storage blue:trims owners.shaper[0].id
execute if score #.templates_temp blue.misc matches 0 store result storage blue:trims stored_items[-1].Count byte 1 run scoreboard players get #.template_loot blue.misc
execute if score #.templates_temp blue.misc matches 0 unless data storage blue:trims stored_items[-1].player_id run data remove storage blue:trims stored_items[-1]
scoreboard players set #.template_loot blue.misc 1