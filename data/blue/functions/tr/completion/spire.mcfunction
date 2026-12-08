tag @s add blue.tr.spire
advancement grant @a only blue:tr/display/spire
execute if score #.tr.objective_announcements blue.config matches 1 run playsound entity.ender_dragon.growl player @a[distance=16..] 0 -100 0 0 1.3 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.spire_completed blue.config matches 1.. run scoreboard players operation #.tr.spire_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.spire_completed blue.config matches 1.. run scoreboard players operation #.tr.spire_completed blue.config = #.tr.objective_completion blue.config
execute positioned ~ ~-0.1 ~ if entity @s[distance=..0.01] run scoreboard players set #.objective_temp blue.misc 2
execute if score #.tr.objective_announcements blue.config matches 1 if score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Spire","color":"#BE20C7"}]
execute if score #.tr.objective_announcements blue.config matches 1 unless score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion.admin","fallback":"has been given ownership over","color":"gray"}," ",{"translate":"Spire","color":"#BE20C7"}]
data modify storage blue:trims logs.append set value {trim:{"translate":"Spire","color":"#BE20C7"}}
scoreboard players set #.temp blue.misc 11
data modify storage blue:trims temp.list set from storage blue:trims owners.spire
function blue:tr/completion/z/setup
data modify storage blue:trims owners.spire set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/spire
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:spire_armor_trim_smithing_template",Count:4b,count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
advancement revoke @s only blue:tr/quests/spire_crystals
scoreboard players set @s blue.tr.dragons_killed 0
execute if score #.objective_temp blue.misc matches 2 run return 0
scoreboard players set @s blue.tr.primary_data 39
execute rotated 0 0 run function blue:tr/effects/spire/reversal/charge
scoreboard players reset @s blue.tr.primary_data