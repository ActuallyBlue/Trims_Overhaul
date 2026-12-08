tag @s add blue.tr.sentry
advancement grant @a only blue:tr/display/sentry
execute if score #.tr.objective_announcements blue.config matches 1 run playsound item.goat_horn.sound.0 player @a[distance=16..] 0 -100 0 0 1.4 0.5
execute if score #.tr.repeat_objective_completion blue.config matches 1 if score #.tr.sentry_completed blue.config matches 1.. run scoreboard players operation #.tr.sentry_completed blue.config = #.tr.objective_completion blue.config
execute unless score #.tr.sentry_completed blue.config matches 1.. run scoreboard players operation #.tr.sentry_completed blue.config = #.tr.objective_completion blue.config
execute positioned ~ ~-0.1 ~ if entity @s[distance=..0.01] run scoreboard players set #.objective_temp blue.misc 2
execute if score #.tr.objective_announcements blue.config matches 1 if score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Sentry","color":"#4B885B"}]
execute if score #.tr.objective_announcements blue.config matches 1 unless score #.objective_temp blue.misc matches 2 run tellraw @a ["",{"text":"- ","color":"dark_gray"},{"selector":"@s"}," ",{"translate":"blue.tr.announce_completion.admin","fallback":"has been given ownership over","color":"gray"}," ",{"translate":"Sentry","color":"#4B885B"}]
data modify storage blue:trims logs.append set value {trim:{"translate":"Sentry","color":"#4B885B"}}
scoreboard players set #.temp blue.misc 7
data modify storage blue:trims temp.list set from storage blue:trims owners.sentry
function blue:tr/completion/z/setup
data modify storage blue:trims owners.sentry set from storage blue:trims temp.list
execute store result score #.temp blue.misc run loot give @s loot blue:tr/sentry
execute if score #.temp blue.misc matches 0 run data modify storage blue:trims stored_items append value {id:"minecraft:sentry_armor_trim_smithing_template",Count:4b,count:4}
execute if score #.temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players set #.template_loot blue.misc 1
advancement revoke @s only blue:tr/quests/sentry
scoreboard players set @s blue.tr.raids_won 0
execute if score #.objective_temp blue.misc matches 2 run return 0
playsound entity.dragon_fireball.explode player @a[distance=..40] ^ ^ ^2 1.5 1.5
playsound item.goat_horn.sound.0 player @a[distance=..40] ~ ~ ~ 1.5 1.3
particle enchanted_hit ~ ~1 ~ 2 2.5 2 0.3 400 force