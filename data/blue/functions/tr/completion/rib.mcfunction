tag @s add blue.tr.rib
advancement grant @a only blue:tr/display/rib
execute if score #.tr.objective_announcements blue.config matches 1 run playsound entity.wither.shoot player @a[distance=16..] 0 -100 0 0 1.9 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.rib_completed blue.config matches 1.. run scoreboard players operation #.tr.rib_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.rib_completed blue.config matches 1.. run scoreboard players operation #.tr.rib_completed blue.config = #.tr.objective_completion blue.config
execute positioned ~ ~-0.1 ~ if entity @s[distance=..0.01] run scoreboard players set #.objective_temp blue.misc 2
execute if score #.tr.objective_announcements blue.config matches 1 if score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Rib","color":"#E6484B"}]
execute if score #.tr.objective_announcements blue.config matches 1 unless score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion.admin","fallback":"has been given ownership over","color":"gray"}," ",{"translate":"Rib","color":"#E6484B"}]
data modify storage blue:trims logs.append set value {trim:{"translate":"Rib","color":"#E6484B"}}
scoreboard players set #.temp blue.misc 6
data modify storage blue:trims temp.list set from storage blue:trims owners.rib
function blue:tr/completion/z/setup
data modify storage blue:trims owners.rib set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/rib
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:rib_armor_trim_smithing_template",Count:4b,count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
advancement revoke @s only blue:tr/quests/rib
scoreboard players set @s blue.tr.lava_seconds 0
team add blue.tr.rib
execute if score #.objective_temp blue.misc matches 2 run return 0
playsound entity.blaze.shoot player @a[distance=..40] ~ ~ ~ 2 0.5
particle lava ~ ~1 ~ 2 3 2 0 150 force
particle flame ~ ~1 ~ 0 0.2 0 0.1 100