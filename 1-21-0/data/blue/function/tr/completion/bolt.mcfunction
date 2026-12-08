tag @s add blue.tr.bolt
advancement grant @a only blue:tr/display/bolt
execute if score #.tr.objective_announcements blue.config matches 1 run playsound block.trial_spawner.detect_player player @a[distance=16..] 0 -100 0 0 0.8 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.bolt_completed blue.config matches 1.. run scoreboard players operation #.tr.bolt_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.bolt_completed blue.config matches 1.. run scoreboard players operation #.tr.bolt_completed blue.config = #.tr.objective_completion blue.config
data modify storage blue:trims logs.append set value {trim:{"translate":"Bolt","color":"#B65D1A"}}
scoreboard players set #.temp blue.misc 17
data modify storage blue:trims temp.list set from storage blue:trims owners.bolt
function blue:tr/completion/z/setup
data modify storage blue:trims owners.bolt set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/bolt
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:bolt_armor_trim_smithing_template",count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
advancement revoke @s only blue:tr/quests/bolt
scoreboard players set @s blue.tr.plain_vault 0
execute if score #.objective_temp blue.misc matches 2 run return fail
playsound block.trial_spawner.detect_player player @s ~ ~ ~ 2.5 0.75
playsound entity.lightning_bolt.thunder master @s ~ ~ ~ 2.5 2
particle trial_spawner_detection ~ ~0.6 ~ 3 3 3 0 300 force