tag @s add blue.tr.wild
advancement grant @a only blue:tr/display/wild
execute if score #.tr.objective_announcements blue.config matches 1 run playsound entity.player.levelup player @a[distance=16..] 0 -100 0 0 0.9 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.wild_completed blue.config matches 1.. run scoreboard players operation #.tr.wild_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.wild_completed blue.config matches 1.. run scoreboard players operation #.tr.wild_completed blue.config = #.tr.objective_completion blue.config
execute positioned ~ ~-0.1 ~ if entity @s[distance=..0.01] run scoreboard players set #.objective_temp blue.misc 2
execute if score #.tr.objective_announcements blue.config matches 1 if score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Wild","color":"#00D529"}]
execute if score #.tr.objective_announcements blue.config matches 1 unless score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion.admin","fallback":"has been given ownership over","color":"gray"}," ",{"translate":"Wild","color":"#00D529"}]
data modify storage blue:trims logs.append set value {trim:{"translate":"Wild","color":"#00D529"}}
scoreboard players set #.temp blue.misc 16
data modify storage blue:trims temp.list set from storage blue:trims owners.wild
function blue:tr/completion/z/setup
data modify storage blue:trims owners.wild set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/wild
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:wild_armor_trim_smithing_template",Count:4b,count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
advancement revoke @s only blue:tr/quests/wild_tames
scoreboard players set @s blue.tr.animals_bred 0
scoreboard players set @s blue.tr.animals_tamed 0
execute if score #.objective_temp blue.misc matches 2 run return 0
playsound entity.player.levelup player @a[distance=..50] ~ ~ ~ 2.5 0.8
particle spore_blossom_air ~ ~2 ~ 2.5 2 2.5 1 256 force
particle spore_blossom_air ~ ~1 ~ 0.6 0.8 0.6 0.7 200