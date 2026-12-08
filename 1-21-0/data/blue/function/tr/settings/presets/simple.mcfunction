scoreboard players set #.tr.objective_type blue.config 2
scoreboard players set #.tr.objective_completion blue.config 0
scoreboard players set #.tr.trim_locator_bar blue.config 1
scoreboard players set #.tr.death_untrim blue.config 0
scoreboard players set #.tr.death_transfer_amount blue.config 0
scoreboard players set #.tr.owner_finder blue.config 0
scoreboard players set #.tr.ownership_system blue.config 1
scoreboard players set #.tr.require_unlock blue.config 0
scoreboard players set #.tr.random_task_defender blue.config 2
scoreboard players set #.tr.template_clearing blue.config 2
playsound block.bell.use player @s ~ ~ ~ 1 1.8
tellraw @s {"translate":"blue.preset_set","fallback":"Preset set to: %s","color":"gray","with":[{"translate":"blue.tr.preset.simple.name","fallback":"Simple","color":"green"}]}
data modify storage blue:trims logs.append set value {pre:{"translate":"blue.tr.preset.simple.name","fallback":"Simple","color":"green"}}
function blue:shared/get_name
data modify storage blue:trims logs.settings append from storage blue:trims logs.append
function blue:tr/debug/console/setting {msg:"applied Simple preset"}
advancement grant @a only blue:tr/has_template
execute as @a run function blue:tr/inv/force_update
execute as @a run function blue:tr/delayed/locator_bar
data modify storage blue:trims merge.item_data.PickupDelay set value 0s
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