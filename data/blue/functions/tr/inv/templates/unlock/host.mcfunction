execute store result score #.clear_temp blue.misc run clear @s host_armor_trim_smithing_template{blue:{tr:{template:1b}}} 0
execute store result score #.clear_temp0 blue.misc run clear @s host_armor_trim_smithing_template 0
scoreboard players operation #.clear_temp0 blue.misc -= #.clear_temp blue.misc
execute unless score #.clear_temp0 blue.misc matches 1.. run return 0
advancement grant @s only blue:tr/tags unlocked_host
execute if entity @s[tag=blue.tr.host] run return 0
execute if entity @s[advancements={blue:tr/tags={tutorial_pickup_trim=false}}] run function blue:tr/inv/templates/unlock/tutorial
scoreboard players add @s blue.tr.villagers_cured 0
data modify storage blue:trims logs.append set value {trim:{"translate":"Host","color":"#A34646"}}
function blue:shared/get_name
data modify storage blue:trims logs.unlocks append from storage blue:trims logs.append
execute if score #.tr.require_unlock blue.config matches 0 run return 0
execute unless score #.tr.objective_type blue.config matches 1..2 run return 0
tellraw @s [{"translate":"blue.tr.unlock_obj","fallback":"You've unlocked the objective for","color":"gray"},{"text":": ","color":"dark_gray"},{"translate":"Host","color":"#A34646"}]
playsound block.chest.locked player @s ~ ~ ~ 2 0.75
particle damage_indicator ~ ~0.5 ~ 0.4 0.5 0.4 0.1 6 force
execute if score #.tr.objective_type blue.config matches 1 run tellraw @s [{"storage":"blue:trims","nbt":"common_text.unlock","interpret":true,"italic":true},{"translate":"blue.tr.host.obj.quest","fallback":"Gather a village in close council, leaving none outside","color":"gray"}]
execute if score #.tr.objective_type blue.config matches 2 run tellraw @s [{"storage":"blue:trims","nbt":"common_text.unlock","interpret":true,"italic":true},{"translate":"blue.tr.host.obj.task","fallback":"Curist","color":"gray"}]