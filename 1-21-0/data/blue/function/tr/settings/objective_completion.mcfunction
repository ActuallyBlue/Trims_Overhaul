execute unless score #.temp blue.misc matches -123 store success score #.tr.objective_completion blue.config unless score #.tr.objective_completion blue.config matches 1
execute unless score #.temp blue.misc matches -123 if score #.tr.objective_completion blue.config matches 0 run playsound block.note_block.chime player @s ~ ~ ~ 0.5 0.6
execute unless score #.temp blue.misc matches -123 if score #.tr.objective_completion blue.config matches 1 run playsound block.note_block.chime player @s ~ ~ ~ 0.5 0.9
execute if score #.tr.objective_completion blue.config matches 1 run tellraw @s [{"text":" └ ","color":"dark_gray"},[{"translate":"blue.tr.objective_completion","fallback":"Objective Completion","hoverEvent":{"action":"show_text","contents":[{"translate":"blue.tr.objective_completion_hover","fallback":"Objectives are locked after they're completed, enabling a race (ON, OFF)","color":"gray"},{"translate":"blue.tr.objective_completion_extra","fallback":"\nWill reset the locked status of all objectives when disabled, cannot be undone.","color":"dark_gray"}]},"hover_event":{"action":"show_text","value":[{"translate":"blue.tr.objective_completion_hover","fallback":"Objectives are locked after they're completed, enabling a race (ON, OFF)","color":"gray"},{"translate":"blue.tr.objective_completion_extra","fallback":"\nWill reset the locked status of all objectives when disabled, cannot be undone.","color":"dark_gray"}]},"clickEvent":{"action":"run_command","value":"/function blue:tr/settings/objective_completion"},"click_event":{"action":"run_command","command":"/function blue:tr/settings/objective_completion"},"color":"gray"},{"text":": ","color":"dark_gray"},{"translate":"options.on","color":"dark_green"}]]
execute if score #.tr.objective_completion blue.config matches 1 run return fail
tellraw @s [{"text":" └ ","color":"dark_gray"},[{"translate":"blue.tr.objective_completion","fallback":"Objective Completion","hoverEvent":{"action":"show_text","contents":[{"translate":"blue.tr.objective_completion_hover","fallback":"Objectives are locked after they're completed, enabling a race (ON, OFF)","color":"gray"},{"translate":"blue.tr.objective_completion_extra","fallback":"\nWill reset the locked status of all objectives when disabled, cannot be undone.","color":"dark_gray"}]},"hover_event":{"action":"show_text","value":[{"translate":"blue.tr.objective_completion_hover","fallback":"Objectives are locked after they're completed, enabling a race (ON, OFF)","color":"gray"},{"translate":"blue.tr.objective_completion_extra","fallback":"\nWill reset the locked status of all objectives when disabled, cannot be undone.","color":"dark_gray"}]},"clickEvent":{"action":"run_command","value":"/function blue:tr/settings/objective_completion"},"click_event":{"action":"run_command","command":"/function blue:tr/settings/objective_completion"},"color":"gray"},{"text":": ","color":"dark_gray"},{"translate":"options.off","color":"dark_red"}]]
scoreboard players set #.tr.coast_completed blue.config 0
scoreboard players set #.tr.dune_completed blue.config 0
scoreboard players set #.tr.eye_completed blue.config 0
scoreboard players set #.tr.host_completed blue.config 0
scoreboard players set #.tr.raiser_completed blue.config 0
scoreboard players set #.tr.rib_completed blue.config 0
scoreboard players set #.tr.sentry_completed blue.config 0
scoreboard players set #.tr.shaper_completed blue.config 0
scoreboard players set #.tr.silence_completed blue.config 0
scoreboard players set #.tr.snout_completed blue.config 0
scoreboard players set #.tr.spire_completed blue.config 0
scoreboard players set #.tr.tide_completed blue.config 0
scoreboard players set #.tr.vex_completed blue.config 0
scoreboard players set #.tr.ward_completed blue.config 0
scoreboard players set #.tr.wayfinder_completed blue.config 0
scoreboard players set #.tr.wild_completed blue.config 0