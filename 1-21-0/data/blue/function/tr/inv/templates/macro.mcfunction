$execute at @s[advancements={blue:tr/tags={unlocked_$(trim)=false}}] if items entity @s container.* #blue:tr/templates[!custom_data~{blue:{tr:{template:1b}}},!custom_data~{blue:{tr:{no_unlock:1b}}}] run function blue:tr/inv/templates/unlock/$(trim)
$execute if entity @s[tag=blue.tr.$(trim)] run return fail
$execute if score #.tr.$(trim)_completed blue.config matches 0 if function blue:tr/inv/templates/unlock/is_limit if entity @s[advancements={blue:tr/blacklist={$(trim)=false}}] run function blue:tr/completion/$(trim)
execute if score #.tr.template_clearing blue.config matches 0 run return fail
$execute store result score #.template_loot blue.misc run clear @s $(trim)_armor_trim_smithing_template[custom_data~{blue:{tr:{template:1b}}}]
$clear @s $(trim)_armor_trim_smithing_template
execute if score #.template_loot blue.misc matches 0 run return run scoreboard players set #.template_loot blue.misc 1
$execute store result score #.templates_temp blue.misc run loot give @p[tag=blue.tr.$(trim)] loot blue:tr/$(trim)
execute if score #.templates_temp blue.misc matches 1 run return run scoreboard players set #.template_loot blue.misc 1
$data modify storage blue:trims stored_items append value {id:"minecraft:$(trim)_armor_trim_smithing_template",count:1}
$data modify storage blue:trims stored_items[-1].player_id set from storage blue:trims owners.$(trim)[0].id
execute unless data storage blue:trims stored_items[-1].player_id run data remove storage blue:trims stored_items[-1]
execute store result storage blue:trims stored_items[-1].count int 1 run scoreboard players get #.template_loot blue.misc
scoreboard players set #.template_loot blue.misc 1