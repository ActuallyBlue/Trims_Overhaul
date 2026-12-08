playsound block.note_block.chime player @p[gamemode=creative,distance=..9] ~ ~ ~ 1 1.5
scoreboard players set #.temp blue.misc -951828
function blue:tr/settings/export
tellraw @p[gamemode=creative,distance=..9] ["\n",{"translate":"blue.tr.import_success","fallback":"Settings have been successfully imported.","color":"gray"}]
$data modify storage blue:trims temp.export set value {input:$(input)}
function blue:tr/settings/z/iterate with storage blue:trims temp.export.input[-1]
execute store result score #.temp blue.misc run data get storage blue:trims temp.export.display
execute unless score #.temp blue.misc matches 1 run tellraw @p[gamemode=creative,distance=..9] [{"score":{"name":"#.temp","objective":"blue.misc"},"hover_event":{"action":"show_text","value":{"storage":"blue:trims","nbt":"temp.export.display[]","interpret":true,"separator":{"text":", ","color":"dark_gray"},"color":"gray"}},"hoverEvent":{"action":"show_text","contents":{"storage":"blue:trims","nbt":"temp.export.display[]","interpret":true,"separator":{"text":", ","color":"dark_gray"},"color":"gray"}}},{"translate":"blue.tr.settings_short","fallback":" Settings were changed.","color":"gray"}]
execute if score #.temp blue.misc matches 1 run tellraw @p[gamemode=creative,distance=..9] [{"score":{"name":"#.temp","objective":"blue.misc"},"hoverEvent":{"action":"show_text","contents":{"storage":"blue:trims","nbt":"temp.export.display","interpret":true,"color":"gray"}},"hover_event":{"action":"show_text","value":{"storage":"blue:trims","nbt":"temp.export.display","interpret":true,"color":"gray"}}},{"translate":"blue.tr.setting_singular","fallback":" Setting was changed.","color":"gray"}]
data remove storage blue:trims logs.append
execute store result storage blue:trims logs.append.imp int 1 run scoreboard players get #.temp blue.misc
execute as @p[gamemode=creative,distance=..9] run function blue:shared/get_name
data modify storage blue:trims logs.settings append from storage blue:trims logs.append
function blue:tr/debug/console/setting {msg:"might have ran a import command"}
data remove storage blue:trims temp.export
execute as @a run function blue:tr/inv/force_update
execute as @a run function blue:tr/delayed/locator_bar
execute if score #.tr.usage_tracker blue.config matches 1 run schedule function blue:tr/settings/trim/z/usage_tracker_loop 1t
execute if score #.tr.spawn_safezone blue.config matches 1 run schedule function blue:tr/settings/trim/z/spawn_safezone_loop 1t
execute if score #.tr.damage_immunities blue.config matches 1 run schedule function blue:tr/settings/trim/z/damage_immunities_loop 1t
execute unless score #.tr.template_clearing blue.config matches 0 run data modify storage blue:trims merge.item_data.PickupDelay set value 0s
execute if score #.tr.template_clearing blue.config matches 0 run data modify storage blue:trims merge.item_data.PickupDelay set value 40s
execute unless score #.tr.objective_type blue.config matches 2 run return fail
scoreboard objectives add blue.tr.swim custom:swim_one_cm
scoreboard objectives add blue.tr.blocks_swam dummy
scoreboard objectives add blue.tr.walk custom:walk_one_cm
scoreboard objectives add blue.tr.blocks_walked dummy
scoreboard objectives add blue.tr.desert_time dummy
scoreboard objectives add blue.tr.dragons_killed dummy
scoreboard objectives add blue.tr.animals_tamed dummy
scoreboard objectives add blue.tr.animals_bred dummy
scoreboard objectives add blue.tr.ominous_vault dummy
scoreboard objectives add blue.tr.plain_vault dummy
scoreboard objectives add blue.tr.piglin_trades dummy
scoreboard objectives add blue.tr.pre_barter dummy
scoreboard objectives add blue.tr.mobs_killed dummy
scoreboard objectives add blue.tr.silverfish_killed dummy
scoreboard objectives add blue.tr.explosions_survived dummy
scoreboard objectives add blue.tr.villagers_cured dummy
scoreboard objectives add blue.tr.damage_blocked custom:damage_blocked_by_shield
scoreboard objectives add blue.tr.items_fished dummy
scoreboard objectives add blue.tr.items_enchanted dummy
scoreboard objectives add blue.tr.raids_won dummy
scoreboard objectives add blue.tr.lava_seconds dummy
scoreboard objectives add blue.tr.rtd_time dummy
scoreboard objectives add blue.tr.rtd_value dummy
scoreboard objectives add RTD.BLUE trigger
scoreboard players reset * blue.tr.swim
scoreboard players reset * blue.tr.walk
scoreboard players set #60 blue.misc 60