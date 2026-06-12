tag @s add blue.tr.snout
advancement grant @a only blue:tr/display/snout
scoreboard players set @s blue.tr.piglin_trades 0
execute if score #.tr.objective_completion blue.config matches 1 run scoreboard players set #.tr.snout_completed blue.config 1
advancement revoke @s only blue:tr/quests/snout
data modify storage blue:trims logs.append.trim set value {"translate":"Snout","color":"#F2B01A"}
function blue:tr/completion/z/setup
data modify storage blue:trims snout.owner.text set from storage blue:shared player_name
data modify storage blue:trims snout.owner.color set value "#F2B01A"
execute if score #.tr.objective_announcements blue.config matches 1 run tellraw @a [{"text":"- ","color":"dark_gray"},{"selector":"@s","color":"#F2B01A"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Snout","color":"#F2B01A"}]
scoreboard players set #.temp blue.misc 10
function blue:tr/delayed/cmd/trim_messages
scoreboard players set #.template_loot blue.misc 4
loot spawn ~ ~0.5 ~ loot blue:tr/snout
scoreboard players set #.template_loot blue.misc 1
title @s title ""
playsound entity.villager.work_toolsmith player @a ~ ~ ~ 2 0.5
particle falling_dust{block_state:"minecraft:yellow_glazed_terracotta"} ~ ~2 ~ 2 2.5 2 0 300
advancement revoke @s only blue:tr/quests/snout