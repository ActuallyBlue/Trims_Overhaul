tag @s add blue.tr.silence
advancement grant @a only blue:tr/display/silence
execute if score #.tr.objective_announcements blue.config matches 1 run playsound entity.warden.death player @a[distance=16..] 0 -100 0 0 0.7 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.silence_completed blue.config matches 1.. run scoreboard players operation #.tr.silence_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.silence_completed blue.config matches 1.. run scoreboard players operation #.tr.silence_completed blue.config = #.tr.objective_completion blue.config
execute positioned ~ ~-0.1 ~ if entity @s[distance=..0.01] run scoreboard players set #.objective_temp blue.misc 2
execute if score #.tr.objective_announcements blue.config matches 1 if score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Silence","color":"#3842Cf"}]
execute if score #.tr.objective_announcements blue.config matches 1 unless score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion.admin","fallback":"has been given ownership over","color":"gray"}," ",{"translate":"Silence","color":"#3842Cf"}]
data modify storage blue:trims logs.append set value {trim:{"translate":"Silence","color":"#3842Cf"}}
scoreboard players set #.temp blue.misc 9
data modify storage blue:trims temp.list set from storage blue:trims owners.silence
function blue:tr/completion/z/setup
data modify storage blue:trims owners.silence set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/silence
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:silence_armor_trim_smithing_template",Count:4b,count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
advancement revoke @s only blue:tr/quests/silence_down
advancement revoke @s only blue:tr/quests/silence_up
team add blue.tr.silence
execute if score #.objective_temp blue.misc matches 2 run return 0
playsound block.sculk_shrieker.shriek player @a[distance=..40] ~ ~ ~ 2 1.5
playsound entity.warden.death player @a[distance=..60] ~ ~ ~ 2.75 0.5
particle sculk_soul ~ ~0.9 ~ 0.1 0.1 0.1 0.3 400 force