tag @s add blue.tr.ward
advancement grant @a only blue:tr/display/ward
execute if score #.tr.objective_announcements blue.config matches 1 run playsound item.shield.block player @a[distance=16..] 0 -100 0 0 0.6 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.ward_completed blue.config matches 1.. run scoreboard players operation #.tr.ward_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.ward_completed blue.config matches 1.. run scoreboard players operation #.tr.ward_completed blue.config = #.tr.objective_completion blue.config
execute positioned ~ ~-0.1 ~ if entity @s[distance=..0.01] run scoreboard players set #.objective_temp blue.misc 2
execute if score #.tr.objective_announcements blue.config matches 1 if score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Ward","color":"#5C70AE"}]
execute if score #.tr.objective_announcements blue.config matches 1 unless score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion.admin","fallback":"has been given ownership over","color":"gray"}," ",{"translate":"Ward","color":"#5C70AE"}]
data modify storage blue:trims logs.append set value {trim:{"translate":"Ward","color":"#5C70AE"}}
scoreboard players set #.temp blue.misc 14
data modify storage blue:trims temp.list set from storage blue:trims owners.ward
function blue:tr/completion/z/setup
data modify storage blue:trims owners.ward set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/ward
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:ward_armor_trim_smithing_template",Count:4b,count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
advancement revoke @s only blue:tr/quests/ward_stored
scoreboard players set @s blue.tr.damage_blocked 0
execute if score #.objective_temp blue.misc matches 2 run return 0
playsound entity.minecart.riding player @a[distance=..20] ~ ~ ~ 1 2
particle electric_spark ~ ~1 ~ 1 1 1 0.5 300 force
particle mycelium ~ ~2 ~ 4 2.5 4 0 500