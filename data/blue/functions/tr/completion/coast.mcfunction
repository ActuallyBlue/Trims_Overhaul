tag @s add blue.tr.coast
advancement grant @a only blue:tr/display/coast
execute if score #.tr.objective_announcements blue.config matches 1 run playsound entity.puffer_fish.death player @a[distance=16..] 0 -100 0 0 1.3 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.coast_completed blue.config matches 1.. run scoreboard players operation #.tr.coast_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.coast_completed blue.config matches 1.. run scoreboard players operation #.tr.coast_completed blue.config = #.tr.objective_completion blue.config
execute positioned ~ ~-0.1 ~ if entity @s[distance=..0.01] run scoreboard players set #.objective_temp blue.misc 2
execute if score #.tr.objective_announcements blue.config matches 1 if score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Coast","color":"#C1C888"}]
execute if score #.tr.objective_announcements blue.config matches 1 unless score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion.admin","fallback":"has been given ownership over","color":"gray"}," ",{"translate":"Coast","color":"#C1C888"}]
data modify storage blue:trims logs.append set value {trim:{"translate":"Coast","color":"#C1C888"}}
scoreboard players set #.temp blue.misc 1
data modify storage blue:trims temp.list set from storage blue:trims owners.coast
function blue:tr/completion/z/setup
data modify storage blue:trims owners.coast set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/coast
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:coast_armor_trim_smithing_template",Count:4b,count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
scoreboard players set @s blue.tr.items_fished 0
execute if score #.objective_temp blue.misc matches 2 run return 0
playsound entity.puffer_fish.death player @a[distance=..20] ~ ~ ~ 0.8 1.5
playsound entity.cod.death player @a[distance=..20] ~ ~ ~ 1 1.5
particle white_ash ~ ~1 ~ 2 2.25 2 0 900 force