tag @s add blue.tr.rib
advancement grant @a only blue:tr/display/rib
scoreboard players set @s blue.tr.lava_seconds 0
execute if score #.tr.objective_completion blue.config matches 1 run scoreboard players set #.tr.rib_completed blue.config 1
advancement revoke @s only blue:tr/quests/rib_complete
team add blue.tr.rib
data modify storage blue:trims logs.append.trim set value {"translate":"Rib","color":"#E6484B"}
function blue:tr/completion/z/setup
data modify storage blue:trims rib.owner.text set from storage blue:shared player_name
data modify storage blue:trims rib.owner.color set value "#E6484B"
execute if score #.tr.objective_announcements blue.config matches 1 run tellraw @a [{"text":"- ","color":"dark_gray"},{"selector":"@s","color":"#E6484B"}," ",{"translate":"blue.tr.announce_completion","fallback":"has completed the objective for","color":"gray"}," ",{"translate":"Rib","color":"#E6484B"}]
scoreboard players set #.temp blue.misc 6
function blue:tr/delayed/cmd/trim_messages
scoreboard players set #.template_loot blue.misc 4
loot spawn ~ ~0.5 ~ loot blue:tr/rib
scoreboard players set #.template_loot blue.misc 1
execute as @e[type=!#blue:shared/peaceful,distance=0.1..4.5] run damage @s 14 blue:tr/fire by @p
execute at @e[type=!#blue:shared/peaceful,distance=0.1..4.5] run particle small_flame ~ ~1 ~ 0.3 0.5 0.3 0.02 6
particle flame ~ ~1 ~ 0 0.2 0 0.2 20 normal @a[scores={blue.particles=2..}]
playsound entity.blaze.shoot player @a ~ ~ ~ 1 1
playsound entity.blaze.shoot player @a ~ ~ ~ 2 0.5
particle lava ~ ~1 ~ 0.65 0.5 0.65 0 48
particle flame ~ ~1 ~ 0 0.2 0 0.2 30