tag @s add blue.tr.flow
advancement grant @a only blue:tr/display/flow
execute if score #.tr.objective_announcements blue.config matches 1 run playsound entity.breeze.wind_burst player @a[distance=16..] 0 -100 0 0 1.7 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.flow_completed blue.config matches 1.. run scoreboard players operation #.tr.flow_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.flow_completed blue.config matches 1.. run scoreboard players operation #.tr.flow_completed blue.config = #.tr.objective_completion blue.config
data modify storage blue:trims logs.append set value {trim:{"translate":"Flow","color":"#85B2C5"}}
scoreboard players set #.temp blue.misc 18
data modify storage blue:trims temp.list set from storage blue:trims owners.flow
function blue:tr/completion/z/setup
data modify storage blue:trims owners.flow set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/flow
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:flow_armor_trim_smithing_template",count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
advancement revoke @s only blue:tr/quests/flow_kills
scoreboard players set @s blue.tr.ominous_vault 0
execute if score #.objective_temp blue.misc matches 2 run return fail
playsound block.trial_spawner.ominous_activate player @a[distance=..60] ~ ~ ~ 3 0.5
playsound entity.breeze.inhale player @a[distance=..40] ~ ~ ~ 2 0.5
particle trial_spawner_detection_ominous ~ ~1 ~ 3 4 3 0.07 600 force