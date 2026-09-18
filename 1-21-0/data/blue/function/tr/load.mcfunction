scoreboard objectives add blue.misc dummy
execute summon area_effect_cloud run function blue:tr/debug/z/damage
kill @n[type=area_effect_cloud,tag=,distance=..1]
execute if score #.restarted blue.misc matches 0.. if score #.Trims_Overhaul blue.misc matches 401 if score #.tr.reload_message blue.config matches 1 run tellraw @a [{"translate":"blue.tr.trims_overhaul","fallback":"Trims Overhaul","color":"#3aa56a"},{"translate":"blue.reload.success","fallback":" has successfully reloaded","color":"dark_green"}," ",{"text":"[]","color":"dark_gray","italic":true,"hoverEvent":{"action":"show_text","contents":{"translate":"blue.reload.disable_message","fallback":"Click here to disable this reload message","color":"gray"}},"hover_event":{"action":"show_text","value":{"translate":"blue.reload.disable_message","fallback":"Click here to disable this reload message","color":"gray"}},"clickEvent":{"action":"run_command","value":"/function blue:tr/settings/reload_message"},"click_event":{"action":"run_command","command":"/function blue:tr/settings/reload_message"}},{"text":" [","color":"gray","italic":true,"extra":[{"translate":"menu.sendFeedback"},"]"],"clickEvent":{"action":"open_url","value":"https://forms.gle/Psh3JSk7drDypPo8A"},"hoverEvent":{"action":"show_text","contents":{"translate":"blue.send_feedback","fallback":"If you have spare time, please answer any of the questions on this anonymous form. This link will be permanent, so feel free to share it.","color":"gray"}},"click_event":{"action":"open_url","url":"https://forms.gle/Psh3JSk7drDypPo8A"},"hover_event":{"action":"show_text","value":{"translate":"blue.send_feedback","fallback":"If you have spare time, please answer any of the questions on this anonymous form. This link will be permanent, so feel free to share it.","color":"gray"}}}]
execute unless score #.restarted blue.misc matches 0.. run tellraw @a [{"text":"\n⚠ ","color":"red"},{"translate":"blue.reload.fail","fallback":"Some datapacks use features that require a server restart","hover_event":{"action":"show_text","value":[{"translate":"blue.tr.trims_overhaul","fallback":"Trims Overhaul","color":"gray"},", ..."]},"hoverEvent":{"action":"show_text","contents":[{"translate":"blue.tr.trims_overhaul","fallback":"Trims Overhaul","color":"gray"},", ..."]}}]
execute unless score #.Trims_Overhaul blue.misc matches 401 run function blue:tr/adjust
execute unless data storage blue:trims unlock_text.text if data storage blue:trims unlock_text run function blue:tr/adjust
scoreboard players reset #.restarted blue.misc
scoreboard players set #.template_loot blue.misc 1
execute if score #.tr.respawning blue.misc matches 1.. run schedule function blue:tr/inv/died/loop 1s
schedule function blue:tr/delayed/5t 1s
schedule function blue:tr/effects/dune/geyser/loop 1s
schedule function blue:tr/effects/dune/sandstorm/loop 1s
schedule function blue:tr/effects/host/guardian/loop 1s
schedule function blue:tr/effects/snout/gamble/axe/loop 1s
schedule function blue:tr/effects/snout/gamble/halt/loop 1s
schedule function blue:tr/effects/ward/kinetic/field/loop 1s
schedule function blue:tr/effects/wild/trap/bind-loop 1s
schedule function blue:tr/effects/bolt/placement/loop 1s