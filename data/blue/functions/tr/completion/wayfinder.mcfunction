tag @s add blue.tr.wayfinder
advancement grant @a only blue:tr/display/wayfinder
execute if score #.tr.objective_announcements blue.config matches 1 run playsound ui.cartography_table.take_result player @a[distance=16..] 0 -100 0 0 1.2 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.wayfinder_completed blue.config matches 1.. run scoreboard players operation #.tr.wayfinder_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.wayfinder_completed blue.config matches 1.. run scoreboard players operation #.tr.wayfinder_completed blue.config = #.tr.objective_completion blue.config
execute positioned ~ ~-0.1 ~ if entity @s[distance=..0.01] run scoreboard players set #.objective_temp blue.misc 2
execute if score #.tr.objective_announcements blue.config matches 1 if score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Wayfinder","color":"#F1FFC8"}]
execute if score #.tr.objective_announcements blue.config matches 1 unless score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion.admin","fallback":"has been given ownership over","color":"gray"}," ",{"translate":"Wayfinder","color":"#F1FFC8"}]
data modify storage blue:trims logs.append set value {trim:{"translate":"Wayfinder","color":"#F1FFC8"}}
scoreboard players set #.temp blue.misc 15
data modify storage blue:trims temp.list set from storage blue:trims owners.wayfinder
function blue:tr/completion/z/setup
data modify storage blue:trims owners.wayfinder set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/wayfinder
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:wayfinder_armor_trim_smithing_template",Count:4b,count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
scoreboard players set @s blue.tr.blocks_walked 0
execute if score #.objective_temp blue.misc matches 2 run return 0
playsound block.end_portal.spawn player @a[distance=..40] ~ ~ ~ 1.2 1.6
particle instant_effect ~ ~0.5 ~ 0.4 0.7 0.4 10 100
particle enchant ~ ~2 ~ 0.4 0.6 0.4 10 500 force