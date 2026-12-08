tag @s add blue.tr.snout
advancement grant @a only blue:tr/display/snout
execute if score #.tr.objective_announcements blue.config matches 1 run playsound entity.piglin.admiring_item player @a[distance=16..] 0 -100 0 0 0.8 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.snout_completed blue.config matches 1.. run scoreboard players operation #.tr.snout_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.snout_completed blue.config matches 1.. run scoreboard players operation #.tr.snout_completed blue.config = #.tr.objective_completion blue.config
execute positioned ~ ~-0.1 ~ if entity @s[distance=..0.01] run scoreboard players set #.objective_temp blue.misc 2
execute if score #.tr.objective_announcements blue.config matches 1 if score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Snout","color":"#F2B01A"}]
execute if score #.tr.objective_announcements blue.config matches 1 unless score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion.admin","fallback":"has been given ownership over","color":"gray"}," ",{"translate":"Snout","color":"#F2B01A"}]
data modify storage blue:trims logs.append set value {trim:{"translate":"Snout","color":"#F2B01A"}}
scoreboard players set #.temp blue.misc 10
data modify storage blue:trims temp.list set from storage blue:trims owners.snout
function blue:tr/completion/z/setup
data modify storage blue:trims owners.snout set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/snout
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:snout_armor_trim_smithing_template",count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
advancement revoke @s only blue:tr/quests/snout
scoreboard players set @s blue.tr.piglin_trades 0
execute if score #.objective_temp blue.misc matches 2 run return 0
playsound entity.villager.work_toolsmith player @a[distance=..40] ~ ~ ~ 2 0.5
playsound entity.piglin.admiring_item player @a[distance=..40] ~ ~ ~ 2 0.7
particle falling_dust{block_state:yellow_glazed_terracotta} ~ ~2 ~ 3 2.5 3 0 400 force