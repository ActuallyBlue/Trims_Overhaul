playsound block.note_block.chime player @p[gamemode=creative,distance=..9] ~ ~ ~ 1 1.5
tellraw @p[gamemode=creative,distance=..9] ["\n\n",{"translate":"blue.tr.import_success","fallback":"Settings have been successfully imported.","color":"gray"}]
execute store result storage blue:trims temp.export.objective_type int 1 run scoreboard players get #.tr.objective_type blue.config
execute store result storage blue:trims temp.export.objective_announcements int 1 run scoreboard players get #.tr.objective_announcements blue.config
execute store result storage blue:trims temp.export.template_clearing int 1 run scoreboard players get #.tr.template_clearing blue.config
execute store result storage blue:trims temp.export.require_unlock int 1 run scoreboard players get #.tr.require_unlock blue.config
execute store result storage blue:trims temp.export.limit_owned_trims int 1 run scoreboard players get #.tr.limit_owned_trims blue.config
execute store result storage blue:trims temp.export.random_task_defender int 1 run scoreboard players get #.tr.random_task_defender blue.config
execute store result storage blue:trims temp.export.death_transfer_amount int 1 run scoreboard players get #.tr.death_transfer_amount blue.config
execute store result storage blue:trims temp.export.manual_transferring int 1 run scoreboard players get #.tr.manual_transferring blue.config
execute store result storage blue:trims temp.export.manual_untrimming int 1 run scoreboard players get #.tr.manual_untrimming blue.config
execute store result storage blue:trims temp.export.owner_finder int 1 run scoreboard players get #.tr.owner_finder blue.config
execute store result storage blue:trims temp.export.reload_message int 1 run scoreboard players get #.tr.reload_message blue.config
execute store result storage blue:trims temp.export.wind_barrage_duration int 1 run scoreboard players get #.flow.wind_barrage_duration blue.config
execute store result storage blue:trims temp.export.throw_cooldown int 1 run scoreboard players get #.shaper.throw_cooldown blue.config
execute store result storage blue:trims temp.export.disfigure_time int 1 run scoreboard players get #.eye.disfigure_time blue.config
execute store result storage blue:trims temp.export.auto_damage int 1 run scoreboard players get #.ward.auto_damage blue.config
execute store result storage blue:trims temp.export.strict_projectile int 1 run scoreboard players get #.rib.strict_projectile blue.config
execute store result storage blue:trims temp.export.trap_limit int 1 run scoreboard players get #.wild.trap_limit blue.config
execute store result storage blue:trims temp.export.gamble_multiplier int 1 run scoreboard players get #.snout.gamble_multiplier blue.config
execute store result storage blue:trims temp.export.gamble_limit int 1 run scoreboard players get #.snout.gamble_limit blue.config
execute store result storage blue:trims temp.export.tracker_range int 1 run scoreboard players get #.wayfinder.tracker_range blue.config
execute store result storage blue:trims temp.export.void_return int 1 run scoreboard players get #.wayfinder.void_return blue.config
execute store result storage blue:trims temp.export.strict_ashen int 1 run scoreboard players get #.rib.strict_ashen blue.config
execute store result storage blue:trims temp.export.strict_scorch int 1 run scoreboard players get #.rib.strict_scorch blue.config
execute store result storage blue:trims temp.export.strict_spawn int 1 run scoreboard players get #.rib.strict_spawn blue.config
execute store result storage blue:trims temp.export.origin_tp int 1 run scoreboard players get #.spire.origin_tp blue.config
execute store result storage blue:trims temp.export.aperture int 1 run scoreboard players get #.spire.aperture blue.config
execute store result storage blue:trims temp.export.bonus_emeralds int 1 run scoreboard players get #.sentry.bonus_emeralds blue.config
execute store result storage blue:trims temp.export.max_shards int 1 run scoreboard players get #.silence.max_shards blue.config
execute store result storage blue:trims temp.export.vortex_griefing int 1 run scoreboard players get #.silence.vortex_griefing blue.config
execute store result storage blue:trims temp.export.quick_lunge int 1 run scoreboard players get #.vex.quick_lunge blue.config
execute store result storage blue:trims temp.export.tnt_bounce int 1 run scoreboard players get #.shaper.tnt_bounce blue.config
execute store result storage blue:trims temp.export.warp_type int 1 run scoreboard players get #.wayfinder.warp_type blue.config
execute store result storage blue:trims temp.export.guidance_range int 1 run scoreboard players get #.spire.guidance_range blue.config
execute store result storage blue:trims temp.export.limit_plunge int 1 run scoreboard players get #.spire.limit_plunge blue.config
execute store result storage blue:trims temp.export.egg_bonus int 1 run scoreboard players get #.tr.egg_bonus blue.config
execute store result storage blue:trims temp.export.gust_strength int 1 run scoreboard players get #.flow.gust_strength blue.config
execute store result storage blue:trims temp.export.placement_range int 1 run scoreboard players get #.bolt.placement_range blue.config
execute store result storage blue:trims temp.export.charge_speed int 1 run scoreboard players get #.sentry.charge_speed blue.config
execute store result storage blue:trims temp.export.limit int 1 run scoreboard players get #.raiser.limit blue.config
execute store result storage blue:trims temp.export.multiplier int 1 run scoreboard players get #.raiser.multiplier blue.config
execute store result storage blue:trims temp.export.death_untrim int 1 run scoreboard players get #.tr.death_untrim blue.config
execute store result storage blue:trims temp.export.trim_locator_bar int 1 run scoreboard players get #.tr.trim_locator_bar blue.config
execute store result storage blue:trims temp.export.ability_shortcuts int 1 run scoreboard players get #.tr.ability_shortcuts blue.config
execute store result storage blue:trims temp.export.ownership_system int 1 run scoreboard players get #.tr.ownership_system blue.config
execute store result storage blue:trims temp.export.objective_completion int 1 run scoreboard players get #.tr.objective_completion blue.config
execute store result storage blue:trims temp.export.vortex_scale int 1 run scoreboard players get #.silence.vortex_scale blue.config
data modify storage blue:trims display set value [['{"text":""}']]
$execute unless score #.tr.objective_type blue.config matches $(ot) run data modify storage blue:trims display append value ['{"translate":"blue.tr.objective_type","fallback":"Objective Type"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.objective_announcements blue.config matches $(oa) run data modify storage blue:trims display append value ['{"translate":"blue.tr.objective_announcements","fallback":"Objective Announcements"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.template_clearing blue.config matches $(tc) run data modify storage blue:trims display append value ['{"translate":"blue.tr.template_clearing","fallback":"Template Clearing"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.require_unlock blue.config matches $(ru) run data modify storage blue:trims display append value ['{"translate":"blue.tr.require_unlock","fallback":"Require Unlock"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.limit_owned_trims blue.config matches $(lot) run data modify storage blue:trims display append value ['{"translate":"blue.tr.limit_owned_trims","fallback":"Limit Owned Trims"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.random_task_defender blue.config matches $(rtd) run data modify storage blue:trims display append value ['{"translate":"blue.tr.random_task_defender","fallback":"Random Task Defender"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.death_transfer_amount blue.config matches $(dta) run data modify storage blue:trims display append value ['{"translate":"blue.tr.death_transfer_amount","fallback":"Death Transfer Amount"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.manual_transferring blue.config matches $(mt) run data modify storage blue:trims display append value ['{"translate":"blue.tr.manual_transferring","fallback":"Manual Transferring"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.manual_untrimming blue.config matches $(mu) run data modify storage blue:trims display append value ['{"translate":"blue.tr.manual_untrimming","fallback":"Manual Untrimming"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.owner_finder blue.config matches $(of) run data modify storage blue:trims display append value ['{"translate":"blue.tr.owner_finder","fallback":"Owner Finder"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.reload_message blue.config matches $(rm) run data modify storage blue:trims display append value ['{"translate":"blue.tr.reload_message","fallback":"Reload Message"}','{"text":", ","color":"gray"}']
$execute unless score #.flow.wind_barrage_duration blue.config matches $(swbd) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.barrage","fallback":"Wind Barrage Duration"}','{"text":", ","color":"gray"}']
$execute unless score #.shaper.throw_cooldown blue.config matches $(stc) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.throw","fallback":"TNT Throw Cooldown"}','{"text":", ","color":"gray"}']
$execute unless score #.eye.disfigure_time blue.config matches $(sdt) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.disfigure","fallback":"Disfigure Time"}','{"text":", ","color":"gray"}']
$execute unless score #.ward.auto_damage blue.config matches $(sad) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.auto_damage","fallback":"Auto Damage"}','{"text":", ","color":"gray"}']
$execute unless score #.wild.trap_limit blue.config matches $(stl) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.trap","fallback":"Grass Trap Limit"}','{"text":", ","color":"gray"}']
$execute unless score #.snout.gamble_multiplier blue.config matches $(sgm) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.gamble_limit","fallback":"Gamble Limit"}','{"text":", ","color":"gray"}']
$execute unless score #.snout.gamble_limit blue.config matches $(sgl) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.gamble","fallback":"Gamble Multiplier"}','{"text":", ","color":"gray"}']
$execute unless score #.wayfinder.tracker_range blue.config matches $(str) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.tracker","fallback":"Tracker Range"}','{"text":", ","color":"gray"}']
$execute unless score #.wayfinder.void_return blue.config matches $(svr) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.return","fallback":"Void Return"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.ownership_system blue.config matches $(os) run data modify storage blue:trims display append value ['{"translate":"blue.tr.ownership_system","fallback":"Ownership System"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.objective_completion blue.config matches $(oc) run data modify storage blue:trims display append value ['{"translate":"blue.tr.objective_completion","fallback":"Objective Completion"}','{"text":", ","color":"gray"}']
$execute unless score #.silence.vortex_scale blue.config matches $(svs) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.vortex_dmg","fallback":"Vortex Damage"}','{"text":", ","color":"gray"}']
$execute unless score #.rib.strict_projectile blue.config matches $(ssp) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.projectile","fallback":"Strict Projectile"}','{"text":", ","color":"gray"}']
$execute unless score #.rib.strict_scorch blue.config matches $(ssc) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.spawn","fallback":"Strict Spawn"}','{"text":", ","color":"gray"}']
$execute unless score #.rib.strict_ashen blue.config matches $(ssa) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.scorch","fallback":"Strict Scorch"}','{"text":", ","color":"gray"}']
$execute unless score #.rib.strict_spawn blue.config matches $(sss) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.ashen","fallback":"Strict Ashen"}','{"text":", ","color":"gray"}']
$execute unless score #.spire.origin_tp blue.config matches $(sot) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.origin","fallback":"Origin-TP"}','{"text":", ","color":"gray"}']
$execute unless score #.spire.aperture blue.config matches $(sap) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.aperture","fallback":"Aperture"}','{"text":", ","color":"gray"}']
$execute unless score #.spire.limit_plunge blue.config matches $(slp) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.limit_plunge","fallback":"Limit Plunge"}','{"text":", ","color":"gray"}']
$execute unless score #.sentry.bonus_emeralds blue.config matches $(sbe) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.emeralds","fallback":"Bonus Emeralds"}','{"text":", ","color":"gray"}']
$execute unless score #.silence.max_shards blue.config matches $(sbs) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.shards","fallback":"Bonus Shards"}','{"text":", ","color":"gray"}']
$execute unless score #.silence.vortex_griefing blue.config matches $(svg) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.vortex","fallback":"Vortex Griefing"}','{"text":", ","color":"gray"}']
$execute unless score #.vex.quick_lunge blue.config matches $(sql) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.quick_lunge","fallback":"Quick Lunge"}','{"text":", ","color":"gray"}']
$execute unless score #.shaper.tnt_bounce blue.config matches $(stb) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.tnt_bounce","fallback":"TNT Bounce"}','{"text":", ","color":"gray"}']
$execute unless score #.wayfinder.warp_type blue.config matches $(swt) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.warp_type","fallback":"Warp Type"}','{"text":", ","color":"gray"}']
$execute unless score #.spire.guidance_range blue.config matches $(sgr) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.guidance_range","fallback":"Guidance Range"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.egg_bonus blue.config matches $(eb) run data modify storage blue:trims display append value ['{"translate":"blue.tr.egg_bonus","fallback":"Dragon Egg Bonus"}','{"text":", ","color":"gray"}']
$execute unless score #.flow.gust_strength blue.config matches $(sgs) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.gust","fallback":"Gust Strength"}','{"text":", ","color":"gray"}']
$execute unless score #.bolt.placement_range blue.config matches $(spr) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.placement","fallback":"Placement Range"}','{"text":", ","color":"gray"}']
$execute unless score #.sentry.charge_speed blue.config matches $(scs) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.charge_speed","fallback":"Charge Speed"}','{"text":", ","color":"gray"}']
$execute unless score #.raiser.limit blue.config matches $(spl) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.proficiency_limit","fallback":"Proficiency Limit"}','{"text":", ","color":"gray"}']
$execute unless score #.raiser.multiplier blue.config matches $(spm) run data modify storage blue:trims display append value ['{"translate":"blue.tr.sm.proficiency_multiplier","fallback":"Proficiency Multiplier"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.death_untrim blue.config matches $(du) run data modify storage blue:trims display append value ['{"translate":"blue.tr.death_untrim","fallback":"Death Untrim"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.trim_locator_bar blue.config matches $(tlb) run data modify storage blue:trims display append value ['{"translate":"blue.tr.trim_locator_bar","fallback":"Trim Locator Bar"}','{"text":", ","color":"gray"}']
$execute unless score #.tr.ability_shortcuts blue.config matches $(ab) run data modify storage blue:trims display append value ['{"translate":"blue.tr.ability_shortcuts","fallback":"Ability Shortcuts"}','{"text":", ","color":"gray"}']
data remove storage blue:trims display[-1][-1]
execute store result score #.temp blue.misc run data get storage blue:trims display
execute if score #.temp blue.misc matches 3.. unless score #.temp blue.misc matches 15..34 run data modify storage blue:trims display[-3][-1] set value '{"text":" and ","color":"gray"}'
execute unless score #.temp blue.misc matches 1 run tellraw @p[gamemode=creative,distance=..9] ""
execute if score #.temp blue.misc matches 1 run data modify storage blue:trims display set value [['{"text":"- ","color":"dark_gray"}','{"translate":"blue.tr.import_failed","fallback":"No settings were changed"}']]
execute if score #.temp blue.misc matches 2..14 run data modify storage blue:trims display append value ['{"translate":"blue.tr.was_changed","fallback":" was changed.","color":"gray"}']
execute if score #.temp blue.misc matches 15..34 run data modify storage blue:trims display append value ['{"translate":"blue.tr.were_changed","fallback":" were changed.","color":"gray"}']
execute if score #.temp blue.misc matches 15..34 run tellraw @p[gamemode=creative,distance=..9] [{"text":"","underlined":true,"hoverEvent":{"action":"show_text","contents":{"storage":"blue:trims","nbt":"display[][]","separator":{"text":". ","color":"black"},"interpret":true}}},{"score":{"name":"#.temp","objective":"blue.misc"}},{"translate":"blue.tr.settings_short","fallback":" Settings were changed.","color":"gray"}]
execute if score #.temp blue.misc matches 35.. run data modify storage blue:trims display set value [['{"text":"- ","color":"dark_gray"}','{"translate":"blue.tr.all_changed","fallback":"All settings were changed","color":"gray"}']]
execute unless score #.temp blue.misc matches 15..34 run tellraw @p[gamemode=creative,distance=..9] {"storage":"blue:trims","nbt":"display[][]","interpret":true,"separator":""}
execute unless score #.temp blue.misc matches 1 run function blue:tr/settings/z/import with storage blue:trims temp.export
$scoreboard players set #.flow.wind_barrage_duration blue.config $(swbd)
$scoreboard players set #.shaper.throw_cooldown blue.config $(stc)
$scoreboard players set #.eye.disfigure_time blue.config $(sdt)
$scoreboard players set #.ward.auto_damage blue.config $(sad)
$scoreboard players set #.wild.trap_limit blue.config $(stl)
$scoreboard players set #.snout.gamble_multiplier blue.config $(sgm)
$scoreboard players set #.snout.gamble_limit blue.config $(sgl)
$scoreboard players set #.wayfinder.tracker_range blue.config $(str)
$scoreboard players set #.wayfinder.void_return blue.config $(svr)
$scoreboard players set #.tr.ownership_system blue.config $(os)
$scoreboard players set #.tr.objective_completion blue.config $(oc)
$scoreboard players set #.silence.vortex_scale blue.config $(svs)
$scoreboard players set #.rib.strict_ashen blue.config $(ssa)
$scoreboard players set #.rib.strict_projectile blue.config $(ssp)
$scoreboard players set #.rib.strict_scorch blue.config $(ssc)
$scoreboard players set #.rib.strict_spawn blue.config $(sss)
$scoreboard players set #.spire.origin_tp blue.config $(sot)
$scoreboard players set #.spire.aperture blue.config $(sap)
$scoreboard players set #.sentry.bonus_emeralds blue.config $(sbe)
$scoreboard players set #.silence.max_shards blue.config $(sbs)
$scoreboard players set #.silence.vortex_griefing blue.config $(svg)
$scoreboard players set #.vex.quick_lunge blue.config $(sql)
$scoreboard players set #.tr.objective_type blue.config $(ot)
$scoreboard players set #.tr.objective_announcements blue.config $(oa)
$scoreboard players set #.tr.template_clearing blue.config $(tc)
$scoreboard players set #.tr.require_unlock blue.config $(ru)
$scoreboard players set #.tr.limit_owned_trims blue.config $(lot)
$scoreboard players set #.tr.random_task_defender blue.config $(rtd)
$scoreboard players set #.tr.death_transfer_amount blue.config $(dta)
$scoreboard players set #.tr.manual_transferring blue.config $(mt)
$scoreboard players set #.tr.manual_untrimming blue.config $(mu)
$scoreboard players set #.tr.owner_finder blue.config $(of)
$scoreboard players set #.tr.reload_message blue.config $(rm)
$scoreboard players set #.shaper.tnt_bounce blue.config $(stb)
$scoreboard players set #.wayfinder.warp_type blue.config $(swt)
$scoreboard players set #.spire.guidance_range blue.config $(sgr)
$scoreboard players set #.spire.limit_plunge blue.config $(slp)
$scoreboard players set #.tr.egg_bonus blue.config $(eb)
$scoreboard players set #.flow.gust_strength blue.config $(sgs)
$scoreboard players set #.bolt.placement_range blue.config $(spr)
$scoreboard players set #.sentry.charge_speed blue.config $(scs)
$scoreboard players set #.raiser.limit blue.config $(spl)
$scoreboard players set #.raiser.multiplier blue.config $(spm)
$scoreboard players set #.tr.death_untrim blue.config $(du)
$scoreboard players set #.tr.trim_locator_bar blue.config $(tlb)
$scoreboard players set #.tr.ability_shortcuts blue.config $(ab)
data remove storage blue:trims temp.export