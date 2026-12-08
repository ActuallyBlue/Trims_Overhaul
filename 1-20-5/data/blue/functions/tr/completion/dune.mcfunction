tag @s add blue.tr.dune
advancement grant @a only blue:tr/display/dune
execute if score #.tr.objective_announcements blue.config matches 1 run playsound item.brush.brushing.sand.complete player @a[distance=16..] 0 -100 0 0 0.5 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.dune_completed blue.config matches 1.. run scoreboard players operation #.tr.dune_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.dune_completed blue.config matches 1.. run scoreboard players operation #.tr.dune_completed blue.config = #.tr.objective_completion blue.config
execute positioned ~ ~-0.1 ~ if entity @s[distance=..0.01] run scoreboard players set #.objective_temp blue.misc 2
execute if score #.tr.objective_announcements blue.config matches 1 if score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Dune","color":"#E7C547"}]
execute if score #.tr.objective_announcements blue.config matches 1 unless score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion.admin","fallback":"has been given ownership over","color":"gray"}," ",{"translate":"Dune","color":"#E7C547"}]
data modify storage blue:trims logs.append set value {trim:{"translate":"Dune","color":"#E7C547"}}
scoreboard players set #.temp blue.misc 2
data modify storage blue:trims temp.list set from storage blue:trims owners.dune
function blue:tr/completion/z/setup
data modify storage blue:trims owners.dune set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/dune
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:dune_armor_trim_smithing_template",count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
advancement revoke @s only blue:tr/quests/dune
scoreboard players set @s blue.tr.desert_time 0
execute if score #.objective_temp blue.misc matches 2 run return 0
playsound block.suspicious_gravel.place player @a[distance=..40] ~ ~ ~ 2 0.5
playsound item.brush.brushing.sand player @a[distance=..50] ~ ~ ~ 2.5 0.5
particle falling_dust{block_state:sand} ~ ~1 ~ 3 3 3 0 700 force