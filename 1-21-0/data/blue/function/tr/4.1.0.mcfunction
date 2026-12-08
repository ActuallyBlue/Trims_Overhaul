execute as @e[x=200600,y=1,z=200600,distance=..16,type=item] run function blue:tr/4.1.0-store
tag @e[scores={blue.misc=-721}] add blue.tr.wild.tamed
scoreboard objectives remove blue.food
data modify storage blue:trims logs.unlocks set from storage blue:trims logs.unlock
data remove storage blue:trims logs.unlock
data modify storage blue:trims logs.transfers set from storage blue:trims logs.transfer
data remove storage blue:trims logs.transfer
data remove storage blue:trims combat_badge
data remove storage blue:trims trust_badge
data remove storage blue:trims partial_trust_badge
data remove storage blue:trims fear_text
data remove storage blue:trims muffle_text
data remove storage blue:trims unlock_text
data remove storage blue:trims compass
data remove storage blue:trims flow
data remove storage blue:trims temp.click
data remove storage blue:trims temp.compass
data remove storage blue:trims logs.datapack
data remove storage blue:trims merge.return_item
data remove storage blue:trims item
execute if score #.tr.wild_quest_cave blue.config matches 6 run scoreboard players set #.tr.wild_quest_cave blue.config 7
kill b163102f-0-0-0-100000000
execute unless data storage blue:trims logs.completion[].by run return fail
data modify storage blue:trims completion_backup set from storage blue:trims logs.completion
data modify storage blue:trims temp.update_logs set from storage blue:trims logs.completion
data remove storage blue:trims logs.completion
execute if data storage blue:trims temp.update_logs[0] run function blue:tr/4.1.0-loop
data remove storage blue:trims temp.update_logs