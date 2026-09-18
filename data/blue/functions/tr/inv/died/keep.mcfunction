execute if data storage blue:trims item.Item.tag.Trim if score #.tr.death_untrim blue.config matches 1 if score #.tr.ownership_system blue.config matches 1 run function blue:tr/inv/untrim/item
execute if data storage blue:trims item.Item.tag.Trim if score #.tr.death_untrim blue.config matches 1 if score #.tr.ownership_system blue.config matches 1 run return 0
scoreboard players reset #.template_temp blue.misc
execute if score #.player blue.tr.died matches 1.. unless score #.drop_temp blue.misc >= #.tr.death_transfer_amount blue.config run function blue:tr/inv/died/swap
execute if score #.template_temp blue.misc matches 1 run return 0
execute if entity @s[tag=blue.tr.extra] run return 0
data modify entity @s {} merge from storage blue:trims merge.return_item
scoreboard players set #.template_temp blue.misc 0
execute as b163102f-0-0-0-100000000 if predicate blue:tr/hold_template run scoreboard players set #.template_temp blue.misc 1
execute if score #.template_temp blue.misc matches 0 run scoreboard players operation @s blue.id = #.death_link blue.id
execute if score #.template_temp blue.misc matches 0 in overworld run tp 200600 1 200600
execute if score #.template_temp blue.misc matches 0 run return 0
execute store result score #.template_temp blue.misc run data get storage blue:trims item.Item.Count
execute if score #.template_temp blue.misc matches 5.. run scoreboard players set #.template_temp blue.misc 4
execute if data storage blue:trims item.Item{id:"minecraft:wayfinder_armor_trim_smithing_template"} run scoreboard players operation #.wayfinder_stored blue.misc += #.template_temp blue.misc
execute if data storage blue:trims item.Item{id:"minecraft:silence_armor_trim_smithing_template"} run scoreboard players operation #.silence_stored blue.misc += #.template_temp blue.misc
execute if data storage blue:trims item.Item{id:"minecraft:shaper_armor_trim_smithing_template"} run scoreboard players operation #.shaper_stored blue.misc += #.template_temp blue.misc
execute if data storage blue:trims item.Item{id:"minecraft:raiser_armor_trim_smithing_template"} run scoreboard players operation #.raiser_stored blue.misc += #.template_temp blue.misc
execute if data storage blue:trims item.Item{id:"minecraft:sentry_armor_trim_smithing_template"} run scoreboard players operation #.sentry_stored blue.misc += #.template_temp blue.misc
execute if data storage blue:trims item.Item{id:"minecraft:spire_armor_trim_smithing_template"} run scoreboard players operation #.spire_stored blue.misc += #.template_temp blue.misc
execute if data storage blue:trims item.Item{id:"minecraft:coast_armor_trim_smithing_template"} run scoreboard players operation #.coast_stored blue.misc += #.template_temp blue.misc
execute if data storage blue:trims item.Item{id:"minecraft:snout_armor_trim_smithing_template"} run scoreboard players operation #.snout_stored blue.misc += #.template_temp blue.misc
execute if data storage blue:trims item.Item{id:"minecraft:ward_armor_trim_smithing_template"} run scoreboard players operation #.ward_stored blue.misc += #.template_temp blue.misc
execute if data storage blue:trims item.Item{id:"minecraft:dune_armor_trim_smithing_template"} run scoreboard players operation #.dune_stored blue.misc += #.template_temp blue.misc
execute if data storage blue:trims item.Item{id:"minecraft:wild_armor_trim_smithing_template"} run scoreboard players operation #.wild_stored blue.misc += #.template_temp blue.misc
execute if data storage blue:trims item.Item{id:"minecraft:tide_armor_trim_smithing_template"} run scoreboard players operation #.tide_stored blue.misc += #.template_temp blue.misc
execute if data storage blue:trims item.Item{id:"minecraft:host_armor_trim_smithing_template"} run scoreboard players operation #.host_stored blue.misc += #.template_temp blue.misc
execute if data storage blue:trims item.Item{id:"minecraft:eye_armor_trim_smithing_template"} run scoreboard players operation #.eye_stored blue.misc += #.template_temp blue.misc
execute if data storage blue:trims item.Item{id:"minecraft:rib_armor_trim_smithing_template"} run scoreboard players operation #.rib_stored blue.misc += #.template_temp blue.misc
execute if data storage blue:trims item.Item{id:"minecraft:vex_armor_trim_smithing_template"} run scoreboard players operation #.vex_stored blue.misc += #.template_temp blue.misc
kill