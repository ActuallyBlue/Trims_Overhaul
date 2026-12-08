advancement grant @s only blue:tr/tags unlocked_eye
execute if entity @s[tag=blue.tr.eye] run return fail
execute if entity @s[advancements={blue:tr/tags={tutorial_pickup_trim=false}}] run function blue:tr/inv/templates/unlock/tutorial
scoreboard players add @s blue.tr.silverfish_killed 0
data modify storage blue:trims logs.append set value {trim:{"translate":"Eye","color":"#1F8A46"}}
function blue:shared/get_name
data modify storage blue:trims logs.unlocks append from storage blue:trims logs.append
execute if score #.tr.require_unlock blue.config matches 0 run return fail
execute unless score #.tr.objective_type blue.config matches 1..2 run return fail
tellraw @s [{"translate":"blue.tr.unlock_obj","fallback":"You've unlocked the objective for","color":"gray"},{"text":": ","color":"dark_gray"},{"translate":"Eye","color":"#1F8A46"}]
playsound block.chest.locked player @s ~ ~ ~ 2 0.75
particle glow ~ ~1 ~ 0.3 0.4 0.3 0.5 16 force
execute if score #.tr.objective_type blue.config matches 1 run tellraw @s [{"storage":"blue:trims","nbt":"common_text.unlock","interpret":true,"italic":true},{"translate":"blue.tr.eye.obj.quest","fallback":"Peer into a Glowing crowd, then manifest within its midst","color":"gray"}]
execute if score #.tr.objective_type blue.config matches 2 run tellraw @s [{"storage":"blue:trims","nbt":"common_text.unlock","interpret":true,"italic":true},{"translate":"blue.tr.eye.obj.task","fallback":"Silver Slayer","color":"gray"}]