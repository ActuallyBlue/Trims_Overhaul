tag @s add blue.tr.eye
advancement grant @a only blue:tr/display/eye
execute if score #.tr.objective_announcements blue.config matches 1 run playsound block.end_portal_frame.fill player @a[distance=16..] 0 -100 0 0 0.6 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.eye_completed blue.config matches 1.. run scoreboard players operation #.tr.eye_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.eye_completed blue.config matches 1.. run scoreboard players operation #.tr.eye_completed blue.config = #.tr.objective_completion blue.config
execute positioned ~ ~-0.1 ~ if entity @s[distance=..0.01] run scoreboard players set #.objective_temp blue.misc 2
execute if score #.tr.objective_announcements blue.config matches 1 if score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Eye","color":"#1F8A46"}]
execute if score #.tr.objective_announcements blue.config matches 1 unless score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion.admin","fallback":"has been given ownership over","color":"gray"}," ",{"translate":"Eye","color":"#1F8A46"}]
data modify storage blue:trims logs.append set value {trim:{"translate":"Eye","color":"#1F8A46"}}
scoreboard players set #.temp blue.misc 3
data modify storage blue:trims temp.list set from storage blue:trims owners.eye
function blue:tr/completion/z/setup
data modify storage blue:trims owners.eye set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/eye
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:eye_armor_trim_smithing_template",Count:4b,count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
advancement revoke @s only blue:tr/quests/eye
scoreboard players set @s blue.tr.silverfish_killed 0
execute if score #.objective_temp blue.misc matches 2 run return 0
playsound block.end_portal.spawn player @a[distance=..20] ~ ~ ~ 1.5 2
particle scrape ~ ~1 ~ 0.3 0.3 0.3 70 400 force
particle glow ~ ~2 ~ 5 3 5 0 180