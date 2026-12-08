execute unless score #.temp blue.misc matches -123 run function blue:tr/debug/console/setting {msg:"changed usage_tracker"}
execute unless score #.temp blue.misc matches -123 store success score #.tr.usage_tracker blue.config unless score #.tr.usage_tracker blue.config matches 1
execute unless score #.temp blue.misc matches -123 if score #.tr.usage_tracker blue.config matches 0 run playsound block.note_block.chime player @s ~ ~ ~ 0.5 0.6
execute unless score #.temp blue.misc matches -123 if score #.tr.usage_tracker blue.config matches 1 run playsound block.note_block.chime player @s ~ ~ ~ 0.5 0.9
execute if score #.tr.usage_tracker blue.config matches 1 run tellraw @s [{"translate":"blue.tr.usage_tracker","fallback":"Usage Tracker","color":"gray","hoverEvent":{"action":"show_text","contents":[{"translate":"blue.tr.usage_tracker.hover","fallback":"Every second, increment a per-trim value per user. In other words, track which trims are used the most. (OFF, ON)","color":"gray"},{"translate":"blue.tr.usage_tracker.note","fallback":"\n%s to view it or, remove last word to hide it. Won't be reset when disabled.","color":"dark_gray","with":[{"text":"/scoreboard objectives setdisplay sidebar blue.usage_tacker","color":"#777777"}]}]},"hover_event":{"action":"show_text","value":[{"translate":"blue.tr.usage_tracker.hover","fallback":"Every second, increment a per-trim value per user. In other words, track which trims are used the most. (OFF, ON)","color":"gray"},{"translate":"blue.tr.usage_tracker.note","fallback":"\n%s to view it or, remove last word to hide it. Won't be reset when disabled.","color":"dark_gray","with":[{"text":"/scoreboard objectives setdisplay sidebar blue.usage_tacker","color":"#777777"}]}]},"clickEvent":{"action":"run_command","value":"/function blue:tr/settings/trim/usage_tracker"},"click_event":{"action":"run_command","command":"/function blue:tr/settings/trim/usage_tracker"}},{"text":": ","color":"dark_gray"},{"translate":"options.on","color":"dark_green"}]
execute if score #.tr.usage_tracker blue.config matches 0 run tellraw @s [{"translate":"blue.tr.usage_tracker","fallback":"Usage Tracker","color":"gray","hoverEvent":{"action":"show_text","contents":[{"translate":"blue.tr.usage_tracker.hover","fallback":"Every second, increment a per-trim value per user. In other words, track which trims are used the most. (OFF, ON)","color":"gray"},{"translate":"blue.tr.usage_tracker.note","fallback":"\n%s to view it or, remove last word to hide it. Won't be reset when disabled.","color":"dark_gray","with":[{"text":"/scoreboard objectives setdisplay sidebar blue.usage_tacker","color":"#777777"}]}]},"hover_event":{"action":"show_text","value":[{"translate":"blue.tr.usage_tracker.hover","fallback":"Every second, increment a per-trim value per user. In other words, track which trims are used the most. (OFF, ON)","color":"gray"},{"translate":"blue.tr.usage_tracker.note","fallback":"\n%s to view it or, remove last word to hide it. Won't be reset when disabled.","color":"dark_gray","with":[{"text":"/scoreboard objectives setdisplay sidebar blue.usage_tacker","color":"#777777"}]}]},"clickEvent":{"action":"run_command","value":"/function blue:tr/settings/trim/usage_tracker"},"click_event":{"action":"run_command","command":"/function blue:tr/settings/trim/usage_tracker"}},{"text":": ","color":"dark_gray"},{"translate":"options.off","color":"dark_red"}]
execute if score #.tr.usage_tracker blue.config matches 0 run return run schedule clear blue:tr/settings/trim/z/usage_tracker_loop
scoreboard objectives add blue.usage_tracker dummy {"translate":"blue.tr.usage_tracker","fallback":"Usage Tracker","color":"gray","extra":[" (s)"]}
scoreboard players display name .Coast blue.usage_tracker {"translate":"Coast"}
scoreboard players display name .Dune blue.usage_tracker {"translate":"Dune"}
scoreboard players display name .Eye blue.usage_tracker {"translate":"Eye"}
scoreboard players display name .Host blue.usage_tracker {"translate":"Host"}
scoreboard players display name .Raiser blue.usage_tracker {"translate":"Raiser"}
scoreboard players display name .Rib blue.usage_tracker {"translate":"Rib"}
scoreboard players display name .Sentry blue.usage_tracker {"translate":"Sentry"}
scoreboard players display name .Shaper blue.usage_tracker {"translate":"Shaper"}
scoreboard players display name .Silence blue.usage_tracker {"translate":"Silence"}
scoreboard players display name .Snout blue.usage_tracker {"translate":"Snout"}
scoreboard players display name .Spire blue.usage_tracker {"translate":"Spire"}
scoreboard players display name .Tide blue.usage_tracker {"translate":"Tide"}
scoreboard players display name .Vex blue.usage_tracker {"translate":"Vex"}
scoreboard players display name .Ward blue.usage_tracker {"translate":"Ward"}
scoreboard players display name .Wayfinder blue.usage_tracker {"translate":"Wayfinder"}
scoreboard players display name .Wild blue.usage_tracker {"translate":"Wild"}
scoreboard players display name .Bolt blue.usage_tracker {"translate":"Bolt"}
scoreboard players display name .Flow blue.usage_tracker {"translate":"Flow"}
schedule function blue:tr/settings/trim/z/usage_tracker_loop 1t