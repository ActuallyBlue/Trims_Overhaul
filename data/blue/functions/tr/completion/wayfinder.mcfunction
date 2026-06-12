scoreboard players set @s blue.tr.blocks_walked 0
tag @s add blue.tr.wayfinder
advancement grant @a only blue:tr/display/wayfinder
execute if score #.tr.objective_completion blue.config matches 1 run scoreboard players set #.tr.wayfinder_completed blue.config 1
data modify storage blue:trims logs.append.trim set value {"translate":"Wayfinder","color":"#F1FFC8"}
function blue:tr/completion/z/setup
data modify storage blue:trims wayfinder.owner.text set from storage blue:shared player_name
data modify storage blue:trims wayfinder.owner.color set value "#F1FFC8"
execute if score #.tr.objective_announcements blue.config matches 1 run tellraw @a [{"text":"- ","color":"dark_gray"},{"selector":"@s","color":"#F1FFC8"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Wayfinder","color":"#F1FFC8"}]
scoreboard players set #.temp blue.misc 15
function blue:tr/delayed/cmd/trim_messages
scoreboard players set #.template_loot blue.misc 4
loot spawn ~ ~0.5 ~ loot blue:tr/wayfinder
scoreboard players set #.template_loot blue.misc 1
playsound block.end_portal.spawn player @a ~ ~ ~ 1.2 1.6
particle enchant ~ ~2 ~ 0.4 0.6 0.4 10 640