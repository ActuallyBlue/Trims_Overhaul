execute store result score #.clear_temp blue.misc run clear @s raiser_armor_trim_smithing_template{blue:{tr:{template:1b}}} 0
execute store result score #.clear_temp0 blue.misc run clear @s raiser_armor_trim_smithing_template 0
scoreboard players operation #.clear_temp0 blue.misc -= #.clear_temp blue.misc
execute unless score #.clear_temp0 blue.misc matches 1.. run return 0
advancement grant @s only blue:tr/tags unlocked_raiser
execute if entity @s[tag=blue.tr.raiser] run return 0
execute if entity @s[advancements={blue:tr/tags={tutorial_pickup_trim=false}}] run function blue:tr/inv/templates/unlock/tutorial
scoreboard players add @s blue.tr.items_enchanted 0
advancement revoke @s only blue:tr/quests/raiser
data modify storage blue:trims logs.append set value {trim:{"translate":"Raiser","color":"#95B623"}}
function blue:shared/get_name
data modify storage blue:trims logs.unlocks append from storage blue:trims logs.append
execute if score #.tr.require_unlock blue.config matches 0 run return 0
execute unless score #.tr.objective_type blue.config matches 1..2 run return 0
tellraw @s [{"translate":"blue.tr.unlock_obj","fallback":"You've unlocked the objective for","color":"gray"},{"text":": ","color":"dark_gray"},{"translate":"Raiser","color":"#95B623"}]
playsound block.chest.locked player @s ~ ~ ~ 2 0.75
particle effect ~ ~0.5 ~ 0.7 0.6 0.7 0 12 force
execute if score #.tr.objective_type blue.config matches 1 run tellraw @s [{"storage":"blue:trims","nbt":"common_text.unlock","interpret":true,"italic":true},{"translate":"blue.tr.raiser.obj.quest","fallback":"Slay with the weakest of enchants without ever failing","color":"gray"}]
execute if score #.tr.objective_type blue.config matches 2 run tellraw @s [{"storage":"blue:trims","nbt":"common_text.unlock","interpret":true,"italic":true},{"translate":"advancements.story.enchant_item.title","color":"gray"}]