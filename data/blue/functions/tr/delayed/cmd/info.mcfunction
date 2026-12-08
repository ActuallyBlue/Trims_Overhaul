playsound ui.button.click player @s 0 -128 0 0 2 0.75
execute if score #.temp Trims_Menu.BLUE matches 53 run function blue:tr/delayed/cmd/objectives
execute if score #.temp Trims_Menu.BLUE matches 53 run return 0
execute if score #.temp Trims_Menu.BLUE matches 50 run tellraw @s [{"text":"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --\n","color":"gray"},{"translate":"blue.tr.menu.description","fallback":"[Description]","clickEvent":{"action":"run_command","value":"/trigger Trims_Menu.BLUE set 51"},"hoverEvent":{"action":"show_text","contents":{"translate":"blue.tr.info.description_hover","fallback":"Full description of the held or current trim, possibly a menu","color":"gray"}},"color":"gray"},{"text":"  |  ","color":"dark_gray"},{"translate":"blue.tr.info.objectives","fallback":"[Objectives]","clickEvent":{"action":"run_command","value":"/trigger Trims_Menu.BLUE set 53"},"hoverEvent":{"action":"show_text","contents":{"translate":"blue.tr.info.objectives_hover","fallback":"Unlocked, Blacklisted, and Completed Objectives","color":"gray"}}},{"text":"  |  ","color":"dark_gray"},{"translate":"blue.tr.info.badges","fallback":"[Badges]","clickEvent":{"action":"run_command","value":"/trigger Trims_Menu.BLUE set 1000"},"hoverEvent":{"action":"show_text","contents":{"translate":"blue.tr.info.badges_hover","fallback":"Certain abilities will have a 'badge' at the end of the description\n- %s has different effects depending on if the target is trusted\n- %s dependent on whether or not the user was hit recently\n- %s universal hoverable note for clarification or extra details","color":"gray","with":[{"text":"⛨","color":"white"},{"text":"⚔","color":"white"},{"text":"ℹ","color":"white"}]}}},"\n-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --"]
execute if score #.temp Trims_Menu.BLUE matches 50 run return 0
execute if score #.tr.trim_description_access blue.config matches 1.. run function blue:tr/delayed/cmd/description_list
execute if score #.tr.trim_description_access blue.config matches 1.. run return 0
item replace block 200600 2 200600 container.10 from entity @s weapon
data modify storage blue:trims item.Item set from block 200600 2 200600 Items[{Slot:10b}]
scoreboard players set #.temp blue.misc 0
execute if entity @s[tag=blue.tr.trim.coast] run scoreboard players set #.temp blue.misc 1
execute if entity @s[tag=blue.tr.trim.dune] run scoreboard players set #.temp blue.misc 2
execute if entity @s[tag=blue.tr.trim.eye] run scoreboard players set #.temp blue.misc 3
execute if entity @s[tag=blue.tr.trim.host] run scoreboard players set #.temp blue.misc 4
execute if entity @s[tag=blue.tr.trim.raiser] run scoreboard players set #.temp blue.misc 5
execute if entity @s[tag=blue.tr.trim.rib] run scoreboard players set #.temp blue.misc 6
execute if entity @s[tag=blue.tr.trim.sentry] run scoreboard players set #.temp blue.misc 7
execute if entity @s[tag=blue.tr.trim.shaper] run scoreboard players set #.temp blue.misc 8
execute if entity @s[tag=blue.tr.trim.silence] run scoreboard players set #.temp blue.misc 9
execute if entity @s[tag=blue.tr.trim.snout] run scoreboard players set #.temp blue.misc 10
execute if entity @s[tag=blue.tr.trim.spire] run scoreboard players set #.temp blue.misc 11
execute if entity @s[tag=blue.tr.trim.tide] run scoreboard players set #.temp blue.misc 12
execute if entity @s[tag=blue.tr.trim.vex] run scoreboard players set #.temp blue.misc 13
execute if entity @s[tag=blue.tr.trim.ward] run scoreboard players set #.temp blue.misc 14
execute if entity @s[tag=blue.tr.trim.wayfinder] run scoreboard players set #.temp blue.misc 15
execute if entity @s[tag=blue.tr.trim.wild] run scoreboard players set #.temp blue.misc 16
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:coast"} run scoreboard players set #.temp blue.misc 1
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:dune"} run scoreboard players set #.temp blue.misc 2
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:eye"} run scoreboard players set #.temp blue.misc 3
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:host"} run scoreboard players set #.temp blue.misc 4
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:raiser"} run scoreboard players set #.temp blue.misc 5
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:rib"} run scoreboard players set #.temp blue.misc 6
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:sentry"} run scoreboard players set #.temp blue.misc 7
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:shaper"} run scoreboard players set #.temp blue.misc 8
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:silence"} run scoreboard players set #.temp blue.misc 9
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:snout"} run scoreboard players set #.temp blue.misc 10
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:spire"} run scoreboard players set #.temp blue.misc 11
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:tide"} run scoreboard players set #.temp blue.misc 12
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:vex"} run scoreboard players set #.temp blue.misc 13
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:ward"} run scoreboard players set #.temp blue.misc 14
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:wayfinder"} run scoreboard players set #.temp blue.misc 15
execute if data storage blue:trims item.Item.tag.Trim{pattern:"minecraft:wild"} run scoreboard players set #.temp blue.misc 16
execute if data storage blue:trims item.Item{id:"minecraft:coast_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 1
execute if data storage blue:trims item.Item{id:"minecraft:dune_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 2
execute if data storage blue:trims item.Item{id:"minecraft:eye_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 3
execute if data storage blue:trims item.Item{id:"minecraft:host_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 4
execute if data storage blue:trims item.Item{id:"minecraft:raiser_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 5
execute if data storage blue:trims item.Item{id:"minecraft:rib_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 6
execute if data storage blue:trims item.Item{id:"minecraft:sentry_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 7
execute if data storage blue:trims item.Item{id:"minecraft:shaper_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 8
execute if data storage blue:trims item.Item{id:"minecraft:silence_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 9
execute if data storage blue:trims item.Item{id:"minecraft:snout_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 10
execute if data storage blue:trims item.Item{id:"minecraft:spire_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 11
execute if data storage blue:trims item.Item{id:"minecraft:tide_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 12
execute if data storage blue:trims item.Item{id:"minecraft:vex_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 13
execute if data storage blue:trims item.Item{id:"minecraft:ward_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 14
execute if data storage blue:trims item.Item{id:"minecraft:wayfinder_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 15
execute if data storage blue:trims item.Item{id:"minecraft:wild_armor_trim_smithing_template"} run scoreboard players set #.temp blue.misc 16
execute if score #.temp blue.misc matches 0 run tellraw @s [{"text":"- ","color":"dark_gray"},{"translate":"blue.tr.info_fail","fallback":"You aren't wearing or holding a trim","color":"gray"}]
function blue:tr/delayed/cmd/trim_messages