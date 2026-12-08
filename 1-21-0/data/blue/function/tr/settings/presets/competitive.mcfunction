scoreboard players set #.tr.objective_type blue.config 1
scoreboard players set #.tr.ownership_system blue.config 1
scoreboard players set #.tr.ability_shortcuts blue.config 2
scoreboard players set #.tr.limit_owned_trims blue.config 2
scoreboard players set #.tr.usage_tracker blue.config 1
scoreboard players set #.raiser.limit blue.config 200
scoreboard players set #.raiser.multiplier blue.config 70
scoreboard players set #.tr.trust_compact blue.config 1
scoreboard players set #.eye.disfigure_time blue.config 20
scoreboard players set #.spire.origin_tp blue.config 0
scoreboard players set #.snout.gamble_multiplier blue.config 12
scoreboard players set #.bolt.placement_range blue.config 50
scoreboard players set #.flow.gust_strength blue.config 20
scoreboard players set #.vex.quick_lunge blue.config 1
scoreboard players set #.rib.strict_projectile blue.config 0
scoreboard players set #.tr.template_clearing blue.config 1
scoreboard players set #.tr.warp_cooldown blue.config 1600
scoreboard players set #.tr.wind_barrage_cooldown blue.config 1600
scoreboard players set #.tr.vortex_cooldown blue.config 1000
scoreboard players set #.tr.sentry_quest blue.config 5
scoreboard players set #.tr.warp_cooldown blue.config 1600
scoreboard players set #.tr.wind_barrage_cooldown blue.config 1600
scoreboard players set #.tr.vortex_cooldown blue.config 1000
playsound block.bell.use player @s ~ ~ ~ 1 1.6
tellraw @s {"translate":"blue.preset_set","fallback":"Preset set to: %s","color":"gray","with":[{"translate":"blue.tr.preset.competitive.name","fallback":"Competitive","color":"dark_red"}]}
data modify storage blue:trims logs.append set value {pre:{"translate":"blue.tr.preset.competitive.name","fallback":"Competitive","color":"dark_red"}}
function blue:shared/get_name
data modify storage blue:trims logs.settings append from storage blue:trims logs.append
function blue:tr/debug/console/setting {msg:"applied Competitive preset"}
advancement grant @a only blue:tr/has_template
execute as @a run function blue:tr/inv/force_update
data modify storage blue:trims merge.item_data.PickupDelay set value 0s
schedule function blue:tr/settings/trim/z/usage_tracker_loop 1s