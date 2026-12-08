advancement grant @s only blue:tr/tags unlocked_bolt
execute if entity @s[tag=blue.tr.bolt] run return fail
execute if entity @s[advancements={blue:tr/tags={tutorial_pickup_trim=false}}] run function blue:tr/inv/templates/unlock/tutorial
scoreboard players add @s blue.tr.plain_vault 0
data modify storage blue:trims logs.append set value {trim:{"translate":"Bolt","color":"#B65D1A"}}
function blue:shared/get_name
data modify storage blue:trims logs.unlocks append from storage blue:trims logs.append
execute if score #.tr.require_unlock blue.config matches 0 run return fail
execute unless score #.tr.objective_type blue.config matches 1..2 run return fail
tellraw @s [{"translate":"blue.tr.unlock_obj","fallback":"You've unlocked the objective for","color":"gray"},{"text":": ","color":"dark_gray"},{"translate":"Bolt","color":"#B65D1A"}]
playsound block.chest.locked player @s ~ ~ ~ 2 0.75
particle trial_spawner_detection ~ ~0.5 ~ 0.3 0.6 0.3 0.05 2 force
execute if score #.tr.objective_type blue.config matches 1 run tellraw @s [{"storage":"blue:trims","nbt":"common_text.unlock","interpret":true,"italic":true},{"translate":"blue.tr.bolt.obj.quest","fallback":"The Creator's song echoes through Trials beneath the moon","color":"gray"}]
execute if score #.tr.objective_type blue.config matches 2 run tellraw @s [{"storage":"blue:trims","nbt":"common_text.unlock","interpret":true,"italic":true},{"translate":"blue.tr.bolt.obj.task","fallback":"Vault Opener","color":"gray"}]