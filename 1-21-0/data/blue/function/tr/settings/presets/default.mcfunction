scoreboard players set #.difficulty blue.misc 2
scoreboard players set #.dune.archaeology_apple blue.config 1
scoreboard players set #.dune.archaeology_totem blue.config 1
scoreboard players set #.silence.vortex_scale blue.config 100
scoreboard players set #.flow.wind_barrage_duration blue.config 180
scoreboard players set #.flow.gust_strength blue.config 17
scoreboard players set #.bolt.placement_range blue.config 35
scoreboard players set #.eye.disfigure_time blue.config 30
scoreboard players set #.ward.auto_damage blue.config 6
scoreboard players set #.wild.trap_limit blue.config 5
scoreboard players set #.snout.gamble_multiplier blue.config 15
scoreboard players set #.snout.gamble_limit blue.config 4
scoreboard players set #.shaper.throw_cooldown blue.config 15
scoreboard players set #.shaper.tnt_bounce blue.config 1
scoreboard players set #.wayfinder.tracker_range blue.config 1
scoreboard players set #.wayfinder.void_return blue.config 1
scoreboard players set #.wayfinder.grapple_halt blue.config 0
scoreboard players set #.wayfinder.warp_type blue.config 1
scoreboard players set #.rib.strict_projectile blue.config 1
scoreboard players set #.rib.strict_scorch blue.config 1
scoreboard players set #.rib.strict_ashen blue.config 1
scoreboard players set #.rib.strict_spawn blue.config 1
scoreboard players set #.spire.origin_tp blue.config 1
scoreboard players set #.spire.aperture blue.config 1
scoreboard players set #.spire.guidance_range blue.config 2
scoreboard players set #.spire.limit_plunge blue.config 1
scoreboard players set #.sentry.charge_speed blue.config 5
scoreboard players set #.sentry.bonus_emeralds blue.config 100
scoreboard players set #.silence.max_shards blue.config 1
scoreboard players set #.silence.vortex_griefing blue.config 0
scoreboard players set #.vex.quick_lunge blue.config 0
scoreboard players set #.raiser.limit blue.config 125
scoreboard players set #.raiser.multiplier blue.config 100
scoreboard players set #.tr.objective_type blue.config 0
scoreboard players set #.tr.objective_completion blue.config 1
scoreboard players set #.tr.repeat_objective_completion blue.config 0
scoreboard players set #.tr.objective_announcements blue.config 1
scoreboard players set #.tr.random_task_defender blue.config 1
scoreboard players set #.tr.require_unlock blue.config 1
scoreboard players set #.tr.ownership_system blue.config 0
scoreboard players set #.tr.limit_owned_trims blue.config 0
scoreboard players set #.tr.owner_finder blue.config 1
scoreboard players set #.tr.death_transfer_amount blue.config 1
scoreboard players set #.tr.manual_transferring blue.config 1
scoreboard players set #.tr.template_clearing blue.config 0
scoreboard players set #.tr.manual_untrimming blue.config 1
scoreboard players set #.tr.ability_shortcuts blue.config 0
scoreboard players set #.tr.egg_bonus blue.config 1
scoreboard players set #.tr.damage_immunities blue.config 0
scoreboard players set #.tr.spawn_safezone blue.config 0
scoreboard players set #.tr.synergy_condition blue.config 1
scoreboard players set #.tr.usage_tracker blue.config 0
scoreboard players set #.tr.death_untrim blue.config 1
scoreboard players set #.tr.trim_locator_bar blue.config 0
scoreboard players set #.tr.reload_message blue.config 1
playsound block.bell.use player @s ~ ~ ~ 1 1.9
tellraw @s {"translate":"blue.preset_set","fallback":"Preset set to: %s","color":"gray","with":[{"translate":"options.gamma.default","color":"white"}]}
data modify storage blue:trims logs.append set value {pre:{"translate":"options.gamma.default","color":"white"}}
function blue:shared/get_name
data modify storage blue:trims logs.settings append from storage blue:trims logs.append
function blue:tr/debug/console/setting {msg:"applied Default preset"}
advancement grant @a only blue:tr/has_template
execute as @a run function blue:tr/inv/force_update
execute as @a run function blue:tr/delayed/locator_bar
data modify storage blue:trims merge.item_data.PickupDelay set value 40s
schedule clear blue:tr/settings/trim/z/damage_immunities_loop
schedule clear blue:tr/settings/trim/z/spawn_safezone_loop
schedule clear blue:tr/settings/trim/z/usage_tracker_loop