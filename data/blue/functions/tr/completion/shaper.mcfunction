tag @s add blue.tr.shaper
advancement grant @a only blue:tr/display/shaper
execute if score #.tr.objective_announcements blue.config matches 1 run playsound entity.generic.explode player @a[distance=16..] 0 -100 0 0 0.6 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.shaper_completed blue.config matches 1.. run scoreboard players operation #.tr.shaper_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.shaper_completed blue.config matches 1.. run scoreboard players operation #.tr.shaper_completed blue.config = #.tr.objective_completion blue.config
execute positioned ~ ~-0.1 ~ if entity @s[distance=..0.01] run scoreboard players set #.objective_temp blue.misc 2
execute if score #.tr.objective_announcements blue.config matches 1 if score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Shaper","color":"#8F8F8F"}]
execute if score #.tr.objective_announcements blue.config matches 1 unless score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion.admin","fallback":"has been given ownership over","color":"gray"}," ",{"translate":"Shaper","color":"#8F8F8F"}]
data modify storage blue:trims logs.append set value {trim:{"translate":"Shaper","color":"#8F8F8F"}}
scoreboard players set #.temp blue.misc 8
data modify storage blue:trims temp.list set from storage blue:trims owners.shaper
function blue:tr/completion/z/setup
data modify storage blue:trims owners.shaper set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/shaper
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:shaper_armor_trim_smithing_template",Count:4b,count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
advancement revoke @s only blue:tr/quests/shaper_kill
scoreboard players set @s blue.tr.explosions_survived 0
execute if score #.objective_temp blue.misc matches 2 run return 0
playsound entity.generic.explode player @a[distance=..50] ~ ~ ~ 2.5 0.7
particle explosion_emitter ~ ~1 ~ 0 0 0 0 1 force
particle smoke ~ ~1 ~ 0.3 0.2 0.3 0.3 256 force