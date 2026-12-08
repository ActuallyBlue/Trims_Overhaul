advancement grant @s only blue:tr/tags unlocked_ward
execute if entity @s[tag=blue.tr.ward] run return fail
execute if entity @s[advancements={blue:tr/tags={tutorial_pickup_trim=false}}] run function blue:tr/inv/templates/unlock/tutorial
scoreboard players add @s blue.tr.damage_blocked 0
data modify storage blue:trims logs.append set value {trim:{"translate":"Ward","color":"#5C70AE"}}
function blue:shared/get_name
data modify storage blue:trims logs.unlocks append from storage blue:trims logs.append
execute if score #.tr.require_unlock blue.config matches 0 run return fail
execute unless score #.tr.objective_type blue.config matches 1..2 run return fail
tellraw @s [{"translate":"blue.tr.unlock_obj","fallback":"You've unlocked the objective for","color":"gray"},{"text":": ","color":"dark_gray"},{"translate":"Ward","color":"#5C70AE"}]
particle sculk_charge_pop ~ ~1 ~ 0.5 0.6 0.5 0.02 10 force
playsound block.chest.locked player @s ~ ~ ~ 2 0.75
execute if score #.tr.objective_type blue.config matches 1 run tellraw @s [{"storage":"blue:trims","nbt":"common_text.unlock","interpret":true,"italic":true},{"translate":"blue.tr.ward.obj.quest","fallback":"Turn aside the various dangers where darkness reigns","color":"gray"}]
execute if score #.tr.objective_type blue.config matches 2 run tellraw @s [{"storage":"blue:trims","nbt":"common_text.unlock","interpret":true,"italic":true},{"translate":"blue.tr.ward.obj.task","fallback":"Damage Soaker","color":"gray"}]