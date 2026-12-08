scoreboard players set #.tr.objective_type blue.config 1
scoreboard players set #.tr.ownership_system blue.config 1
scoreboard players set #.tr.limit_owned_trims blue.config 1
scoreboard players set #.snout.gamble_multiplier blue.config 18
scoreboard players set #.bolt.placement_range blue.config 60
scoreboard players set #.flow.gust_strength blue.config 20
scoreboard players set #.tr.template_clearing blue.config 1
scoreboard players set #.tr.sentry_quest blue.config 6
scoreboard players set #.tr.eye_quest blue.config 14
scoreboard players set #.tr.dune_quest blue.config 6
scoreboard players set #.tr.host_quest blue.config 16
scoreboard players set #.tr.ward_quest blue.config 12
scoreboard players set #.tr.rally_cooldown blue.config 2020
scoreboard players set #.tr.trim_locator_bar blue.config 1
scoreboard players set #.tr.manual_untrimming blue.config 0
scoreboard players set #.tr.death_transfer_amount blue.config 1000
playsound block.bell.use player @s ~ ~ ~ 1 1.5
tellraw @s {"translate":"blue.preset_set","fallback":"Preset set to: %s","color":"gray","with":[{"translate":"options.difficulty.hardcore","color":"dark_red"}]}
data modify storage blue:trims logs.append set value {pre:{"translate":"options.difficulty.hardcore","color":"dark_red"}}
function blue:shared/get_name
data modify storage blue:trims logs.settings append from storage blue:trims logs.append
function blue:tr/debug/console/setting {msg:"applied Hardcore preset"}
advancement grant @a only blue:tr/has_template
execute as @a run function blue:tr/inv/force_update
execute as @a run function blue:tr/delayed/locator_bar
data modify storage blue:trims merge.item_data.PickupDelay set value 0s