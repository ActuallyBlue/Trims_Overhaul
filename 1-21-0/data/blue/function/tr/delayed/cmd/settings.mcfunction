playsound ui.button.click player @s 0 -128 0 0 2 0.75
advancement grant @s[advancements={blue:tr/display/guides/setting_note=false}] only blue:tr/display/guides/setting_note
tellraw @s {"text":"-- -- -- -- -- -- -- -- -- -- -- --","color":"gray"}
scoreboard players set #.temp blue.misc -123
function blue:tr/settings/objective_type
execute unless score #.tr.objective_type blue.config matches 0 run function blue:tr/settings/objective_completion
execute unless score #.tr.objective_type blue.config matches 0 run function blue:tr/settings/objective_announcements
execute if score #.tr.objective_type blue.config matches 2 run function blue:tr/settings/random_task_defender
execute if score #.tr.objective_type blue.config matches 1..2 run function blue:tr/settings/require_unlock
function blue:tr/settings/ownership_system
execute if score #.tr.ownership_system blue.config matches 1 run function blue:tr/settings/limit_owned_trims
execute if score #.tr.ownership_system blue.config matches 1 run function blue:tr/settings/owner_finder
execute if score #.tr.ownership_system blue.config matches 1 run function blue:tr/settings/death_transfer_amount
execute if score #.tr.ownership_system blue.config matches 1 run function blue:tr/settings/manual_transferring
execute if score #.tr.ownership_system blue.config matches 1 run function blue:tr/settings/death_untrim
function blue:tr/settings/template_clearing
function blue:tr/settings/manual_untrimming
scoreboard players reset #.temp blue.misc
tellraw @s ["\n ",{"translate":"blue.tr.trim_settings","fallback":"[Trim Settings]","bold":true,"color":"gray","clickEvent":{"action":"run_command","value":"/trigger Trims_Menu.BLUE set 7"},"click_event":{"action":"run_command","command":"/trigger Trims_Menu.BLUE set 7"},"hoverEvent":{"action":"show_text","contents":[{"translate":"blue.tr.menu.trim_settings_hover","fallback":"Trim Ability Customization","color":"gray"},{"translate":"blue.tr.menu.is_interactable","fallback":"\nText in this menu is interactable","color":"dark_gray","italic":true}]},"hover_event":{"action":"show_text","value":[{"translate":"blue.tr.menu.trim_settings_hover","fallback":"Trim Ability Customization","color":"gray"},{"translate":"blue.tr.menu.is_interactable","fallback":"\nText in this menu is interactable","color":"dark_gray","italic":true}]}},"  ",{"translate":"blue.tr.menu.presets","fallback":"[Presets]","color":"dark_gray","clickEvent":{"action":"run_command","value":"/function blue:tr/settings/presets/menu"},"click_event":{"action":"run_command","command":"/function blue:tr/settings/presets/menu"},"hoverEvent":{"action":"show_text","contents":[{"translate":"blue.tr.menu.presets_hover","fallback":"Quickly modify multiple settings to match official presets - requires operator.","color":"gray"},{"translate":"blue.tr.menu.is_interactable","fallback":"\nText in this menu is interactable","color":"dark_gray","italic":true}]},"hover_event":{"action":"show_text","value":[{"translate":"blue.tr.menu.presets_hover","fallback":"Quickly modify multiple settings to match official presets - requires operator.","color":"gray"},{"translate":"blue.tr.menu.is_interactable","fallback":"\nText in this menu is interactable","color":"dark_gray","italic":true}]}}]
tellraw @s ""
tellraw @s[gamemode=creative] ["      ",{"text":"-- ℹ --\n","hoverEvent":{"action":"show_text","contents":{"translate":"blue.tr.creative.settings","fallback":"If you're an operator, you can click on any of the text above to cycle between its options, with more buttons in the first menu, assuming you stay in Creative mode.\n\nCreative players also bypass some settings (amongst plenty of other things), with the most notable ones being 'Manual Transfer' and 'Template Clearing'","color":"gray"}},"hover_event":{"action":"show_text","value":{"translate":"blue.tr.creative.settings","fallback":"If you're an operator, you can click on any of the text above to cycle between its options, with more buttons in the first menu, assuming you stay in Creative mode.\n\nCreative players also bypass some settings (amongst plenty of other things), with the most notable ones being 'Manual Transfer' and 'Template Clearing'","color":"gray"}}}]
data remove storage blue:trims display
execute if score #.tr.wayfinder_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Wayfinder","color":"#F1FFC8"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.silence_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Silence","color":"#3842Cf"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.raiser_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Raiser","color":"#95B623"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.shaper_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Shaper","color":"#8F8F8F"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.sentry_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Sentry","color":"#4B885B"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.spire_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Spire","color":"#BE20C7"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.coast_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Coast","color":"#C1C888"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.snout_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Snout","color":"#F2B01A"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.ward_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Ward","color":"#5C70AE"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.bolt_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Bolt","color":"#B65D1A"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.flow_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Flow","color":"#85B2C5"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.dune_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Dune","color":"#E7C547"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.wild_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Wild","color":"#00D529"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.tide_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Tide","color":"#199ADD"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.host_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Host","color":"#A34646"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.eye_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Eye","color":"#1F8A46"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.rib_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Rib","color":"#E6484B"},{"text":", ","color":"dark_gray"}]
execute if score #.tr.vex_toggle blue.config matches 0 run data modify storage blue:trims display append value [{"translate":"Vex","color":"#CFC6A5"},{"text":", ","color":"dark_gray"}]
execute unless data storage blue:trims display run return run tellraw @s {"text":"-- -- -- -- -- -- -- -- -- -- -- --","color":"gray"}
data modify storage blue:trims display prepend value [{"translate":"blue.tr.disabled_trims","fallback":"Disabled Trims","color":"gray"},{"text":": ","color":"dark_gray"}]
data remove storage blue:trims display[-1][-1]
tellraw @s {"storage":"blue:trims","nbt":"display","interpret":true}
tellraw @s {"text":"-- -- -- -- -- -- -- -- -- -- -- --","color":"gray"}