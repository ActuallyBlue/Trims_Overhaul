playsound ui.button.click player @s 0 -128 0 0 2 0.75
execute if score #.temp Trims_Menu.BLUE matches 53 run return run function blue:tr/delayed/cmd/objectives
execute if score #.temp Trims_Menu.BLUE matches 50 run return run tellraw @s [{"text":"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --\n","color":"gray"},{"translate":"blue.tr.menu.description","fallback":"[Description]","clickEvent":{"action":"run_command","value":"/trigger Trims_Menu.BLUE set 51"},"click_event":{"action":"run_command","command":"/trigger Trims_Menu.BLUE set 51"},"hoverEvent":{"action":"show_text","contents":{"translate":"blue.tr.info.description_hover","fallback":"Full description of the held or current trim, possibly a menu","color":"gray"}},"hover_event":{"action":"show_text","value":{"translate":"blue.tr.info.description_hover","fallback":"Full description of the held or current trim, possibly a menu","color":"gray"}},"color":"gray"},{"text":"  |  ","color":"dark_gray"},{"translate":"blue.tr.info.objectives","fallback":"[Objectives]","clickEvent":{"action":"run_command","value":"/trigger Trims_Menu.BLUE set 53"},"click_event":{"action":"run_command","command":"/trigger Trims_Menu.BLUE set 53"},"hoverEvent":{"action":"show_text","contents":{"translate":"blue.tr.info.objectives_hover","fallback":"Unlocked, Blacklisted, and Completed Objectives","color":"gray"}},"hover_event":{"action":"show_text","value":{"translate":"blue.tr.info.objectives_hover","fallback":"Unlocked, Blacklisted, and Completed Objectives","color":"gray"}}},{"text":"  |  ","color":"dark_gray"},{"translate":"blue.tr.info.badges","fallback":"[Badges]","clickEvent":{"action":"run_command","value":"/trigger Trims_Menu.BLUE set 1000"},"click_event":{"action":"run_command","command":"/trigger Trims_Menu.BLUE set 1000"},"hoverEvent":{"action":"show_text","contents":{"translate":"blue.tr.info.badges_hover","fallback":"Certain abilities will have a 'badge' at the end of the description\n- %s has different effects depending on if the target is trusted\n- %s dependent on whether or not the user was hit recently\n- %s universal hoverable note for clarification or extra details","color":"gray","with":[{"text":"⛨","color":"white"},{"text":"⚔","color":"white"},{"text":"ℹ","color":"white"}]}},"hover_event":{"action":"show_text","value":{"translate":"blue.tr.info.badges_hover","fallback":"Certain abilities will have a 'badge' at the end of the description\n- %s has different effects depending on if the target is trusted\n- %s dependent on whether or not the user was hit recently\n- %s universal hoverable note for clarification or extra details","color":"gray","with":[{"text":"⛨","color":"white"},{"text":"⚔","color":"white"},{"text":"ℹ","color":"white"}]}}},"\n-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --"]
execute if score #.tr.trim_description_access blue.config matches 1.. run return run function blue:tr/delayed/cmd/description_list
execute unless items entity @s[tag=!blue.tr.trim.any] weapon.* #blue:tr/templates unless items entity @s weapon.* *[trim] run return run tellraw @s [{"text":"- ","color":"dark_gray"},{"translate":"blue.tr.info_fail","fallback":"You aren't wearing or holding a trim","color":"gray"}]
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
execute if entity @s[tag=blue.tr.trim.bolt] run scoreboard players set #.temp blue.misc 17
execute if entity @s[tag=blue.tr.trim.flow] run scoreboard players set #.temp blue.misc 18
execute if items entity @s weapon.* *[trim~{pattern:coast}] run scoreboard players set #.temp blue.misc 1
execute if items entity @s weapon.* *[trim~{pattern:dune}] run scoreboard players set #.temp blue.misc 2
execute if items entity @s weapon.* *[trim~{pattern:eye}] run scoreboard players set #.temp blue.misc 3
execute if items entity @s weapon.* *[trim~{pattern:host}] run scoreboard players set #.temp blue.misc 4
execute if items entity @s weapon.* *[trim~{pattern:raiser}] run scoreboard players set #.temp blue.misc 5
execute if items entity @s weapon.* *[trim~{pattern:rib}] run scoreboard players set #.temp blue.misc 6
execute if items entity @s weapon.* *[trim~{pattern:sentry}] run scoreboard players set #.temp blue.misc 7
execute if items entity @s weapon.* *[trim~{pattern:shaper}] run scoreboard players set #.temp blue.misc 8
execute if items entity @s weapon.* *[trim~{pattern:silence}] run scoreboard players set #.temp blue.misc 9
execute if items entity @s weapon.* *[trim~{pattern:snout}] run scoreboard players set #.temp blue.misc 10
execute if items entity @s weapon.* *[trim~{pattern:spire}] run scoreboard players set #.temp blue.misc 11
execute if items entity @s weapon.* *[trim~{pattern:tide}] run scoreboard players set #.temp blue.misc 12
execute if items entity @s weapon.* *[trim~{pattern:vex}] run scoreboard players set #.temp blue.misc 13
execute if items entity @s weapon.* *[trim~{pattern:ward}] run scoreboard players set #.temp blue.misc 14
execute if items entity @s weapon.* *[trim~{pattern:wayfinder}] run scoreboard players set #.temp blue.misc 15
execute if items entity @s weapon.* *[trim~{pattern:wild}] run scoreboard players set #.temp blue.misc 16
execute if items entity @s weapon.* *[trim~{pattern:bolt}] run scoreboard players set #.temp blue.misc 17
execute if items entity @s weapon.* *[trim~{pattern:flow}] run scoreboard players set #.temp blue.misc 18
execute if items entity @s weapon.* coast_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 1
execute if items entity @s weapon.* dune_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 2
execute if items entity @s weapon.* eye_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 3
execute if items entity @s weapon.* host_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 4
execute if items entity @s weapon.* raiser_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 5
execute if items entity @s weapon.* rib_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 6
execute if items entity @s weapon.* sentry_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 7
execute if items entity @s weapon.* shaper_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 8
execute if items entity @s weapon.* silence_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 9
execute if items entity @s weapon.* snout_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 10
execute if items entity @s weapon.* spire_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 11
execute if items entity @s weapon.* tide_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 12
execute if items entity @s weapon.* vex_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 13
execute if items entity @s weapon.* ward_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 14
execute if items entity @s weapon.* wayfinder_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 15
execute if items entity @s weapon.* wild_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 16
execute if items entity @s weapon.* bolt_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 17
execute if items entity @s weapon.* flow_armor_trim_smithing_template run scoreboard players set #.temp blue.misc 18
execute if score #.temp blue.misc matches 0 run tellraw @s [{"text":"- ","color":"dark_gray"},{"translate":"blue.tr.info_fail","fallback":"You aren't wearing or holding a trim","color":"gray"}]
function blue:tr/delayed/cmd/trim_messages