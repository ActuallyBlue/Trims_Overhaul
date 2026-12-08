execute store result score #.silence.max_shards blue.config run random value -1..200
execute store result score #.silence.vortex_scale blue.config run random value -1..200
execute store result score #.raiser.limit blue.config run random value -1..200
execute store result score #.raiser.multiplier blue.config run random value -1..200
execute store result score #.shaper.throw_cooldown blue.config run random value -1..200
execute store result score #.sentry.bonus_emeralds blue.config run random value -1..200
execute store result score #.sentry.charge_speed blue.config run random value -1..200
execute store result score #.snout.gamble_limit blue.config run random value -1..200
execute store result score #.snout.gamble_multiplier blue.config run random value -1..200
execute store result score #.ward.auto_damage blue.config run random value -1..200
execute store result score #.bolt.placement_range blue.config run random value -1..200
execute store result score #.flow.wind_barrage_duration blue.config run random value -1..200
execute store result score #.flow.gust_strength blue.config run random value -1..200
execute store result score #.wild.trap_limit blue.config run random value -1..200
execute store result score #.eye.disfigure_time blue.config run random value -1..200
execute store result score #.rib.strict_ashen blue.config run random value 0..1
execute store result score #.rib.strict_projectile blue.config run random value 0..1
execute store result score #.rib.strict_scorch blue.config run random value 0..1
execute store result score #.rib.strict_spawn blue.config run random value 0..1
execute store result score #.shaper.tnt_bounce blue.config run random value 0..1
execute store result score #.silence.vortex_griefing blue.config run random value 0..1
execute store result score #.spire.aperture blue.config run random value 0..2
execute store result score #.spire.guidance_range blue.config run random value 0..3
execute store result score #.spire.limit_plunge blue.config run random value 0..1
execute store result score #.spire.origin_tp blue.config run random value 0..1
execute store result score #.tr.ability_shortcuts blue.config run random value 0..3
execute store result score #.tr.death_transfer_amount blue.config run random value 0..1000
execute store result score #.tr.death_untrim blue.config run random value 0..1
execute store result score #.tr.egg_bonus blue.config run random value 0..1
execute store result score #.tr.limit_owned_trims blue.config run random value 0..4
execute store result score #.tr.manual_transferring blue.config run random value 0..1
execute store result score #.tr.manual_untrimming blue.config run random value 0..1
execute store result score #.tr.objective_announcements blue.config run random value 0..1
execute store result score #.tr.objective_completion blue.config run random value 0..3
execute store result score #.tr.objective_type blue.config run random value 0..3
execute store result score #.tr.owner_finder blue.config run random value 0..1
execute store result score #.tr.ownership_system blue.config run random value 0..1
execute store result score #.tr.random_task_defender blue.config run random value 0..2
execute store result score #.tr.reload_message blue.config run random value 0..1
execute store result score #.tr.repeat_objective_completion blue.config run random value 0..1
execute store result score #.tr.require_unlock blue.config run random value 0..1
execute store result score #.tr.spawn_safezone blue.config run random value 0..1
execute store result score #.tr.synergy_condition blue.config run random value 0..1
execute store result score #.tr.template_clearing blue.config run random value 0..3
execute store result score #.tr.usage_tracker blue.config run random value 0..1
execute store result score #.vex.quick_lunge blue.config run random value 0..1
execute store result score #.wayfinder.grapple_halt blue.config run random value 0..1
execute store result score #.wayfinder.tracker_range blue.config run random value 0..2
execute store result score #.wayfinder.void_return blue.config run random value 0..1
execute store result score #.wayfinder.warp_type blue.config run random value 0..3
execute store result score #.tr.trim_locator_bar blue.config run random value 0..1
execute store result score #.tr.damage_immunities blue.config run random value 0..1
playsound block.bell.use player @s ~ ~ ~ 1 1.7
tellraw @s {"translate":"blue.preset_set","fallback":"Preset set to: %s","color":"gray","with":[{"translate":"blue.tr.preset.discombobulate.name","fallback":"Discombobulate","color":"dark_purple"}]}
data modify storage blue:trims logs.append set value {pre:{"translate":"blue.tr.preset.discombobulate.name","fallback":"Discombobulate","color":"dark_purple"}}
function blue:shared/get_name
data modify storage blue:trims logs.settings append from storage blue:trims logs.append
function blue:tr/debug/console/setting {msg:"applied Discombobulate preset"}
advancement grant @a only blue:tr/has_template
advancement grant @a only blue:tr/has_template
execute as @a run function blue:tr/inv/force_update
execute as @a run function blue:tr/delayed/locator_bar
schedule clear blue:tr/settings/trim/z/damage_immunities_loop
schedule clear blue:tr/settings/trim/z/spawn_safezone_loop
schedule clear blue:tr/settings/trim/z/usage_tracker_loop
execute if score #.tr.usage_tracker blue.config matches 1 run schedule function blue:tr/settings/trim/z/usage_tracker_loop 1t
execute if score #.tr.spawn_safezone blue.config matches 1 run schedule function blue:tr/settings/trim/z/spawn_safezone_loop 1t
execute if score #.tr.damage_immunities blue.config matches 1 run schedule function blue:tr/settings/trim/z/damage_immunities_loop 1t
execute unless score #.tr.template_clearing blue.config matches 0 run data modify storage blue:trims merge.item_data.PickupDelay set value 0s
execute if score #.tr.template_clearing blue.config matches 0 run data modify storage blue:trims merge.item_data.PickupDelay set value 40s
execute unless score #.tr.objective_type blue.config matches 2 run return 0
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