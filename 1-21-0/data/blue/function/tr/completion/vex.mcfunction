tag @s add blue.tr.vex
advancement grant @a only blue:tr/display/vex
execute if score #.tr.objective_announcements blue.config matches 1 rotated as @e[limit=3] run playsound entity.vex.ambient player @a[distance=16..] 0 -100 0 0 1 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.vex_completed blue.config matches 1.. run scoreboard players operation #.tr.vex_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.vex_completed blue.config matches 1.. run scoreboard players operation #.tr.vex_completed blue.config = #.tr.objective_completion blue.config
data modify storage blue:trims logs.append set value {trim:{"translate":"Vex","color":"#CFC6A5"}}
scoreboard players set #.temp blue.misc 13
data modify storage blue:trims temp.list set from storage blue:trims owners.vex
function blue:tr/completion/z/setup
data modify storage blue:trims owners.vex set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/vex
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:vex_armor_trim_smithing_template",count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
scoreboard players set @s blue.tr.mobs_killed 0
execute if score #.objective_temp blue.misc matches 2 run return fail
playsound entity.allay.ambient_with_item player @a[distance=..60] ~ ~ ~ 3 2
playsound entity.vex.charge player @a[distance=..40] ~ ~ ~ 2 0.5
particle white_smoke ~ ~1 ~ 0.1 0.1 0.1 0.25 340 force