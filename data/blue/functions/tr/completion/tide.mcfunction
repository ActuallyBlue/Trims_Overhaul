tag @s add blue.tr.tide
advancement grant @a only blue:tr/display/tide
execute if score #.tr.objective_announcements blue.config matches 1 run playsound entity.elder_guardian.ambient player @a[distance=16..] 0 -100 0 0 1.6 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.tide_completed blue.config matches 1.. run scoreboard players operation #.tr.tide_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.tide_completed blue.config matches 1.. run scoreboard players operation #.tr.tide_completed blue.config = #.tr.objective_completion blue.config
execute positioned ~ ~-0.1 ~ if entity @s[distance=..0.01] run scoreboard players set #.objective_temp blue.misc 2
execute if score #.tr.objective_announcements blue.config matches 1 if score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Tide","color":"#199ADD"}]
execute if score #.tr.objective_announcements blue.config matches 1 unless score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion.admin","fallback":"has been given ownership over","color":"gray"}," ",{"translate":"Tide","color":"#199ADD"}]
data modify storage blue:trims logs.append set value {trim:{"translate":"Tide","color":"#199ADD"}}
scoreboard players set #.temp blue.misc 12
data modify storage blue:trims temp.list set from storage blue:trims owners.tide
function blue:tr/completion/z/setup
data modify storage blue:trims owners.tide set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/tide
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:tide_armor_trim_smithing_template",Count:4b,count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
advancement revoke @s only blue:tr/quests/tide
scoreboard players set @s blue.tr.blocks_swam 0
execute if score #.objective_temp blue.misc matches 2 run return 0
playsound entity.elder_guardian.death player @a[distance=..24] ~ ~ ~ 3 0.65
particle dripping_water ~ ~1 ~ 2 2 2 0 480 force
particle fishing ~ ~0.6 ~ 1.5 1 1.5 0.125 150