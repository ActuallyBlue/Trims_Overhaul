advancement revoke @s only blue:tr/ability/rally
item replace block 200600 2 200600 container.10 from entity @s weapon
data modify storage blue:trims item.Item set from block 200600 2 200600 Items[{Slot:10b}]
execute store result score #.temp blue.misc run time query gametime
execute store result score #.temp0 blue.misc run data get storage blue:trims item.Item.components."minecraft:custom_data".blue.use_timestamp
scoreboard players operation #.temp0 blue.misc += #.tr.rally_cooldown blue.config
scoreboard players operation #.temp0 blue.misc -= #.temp blue.misc
scoreboard players operation #.temp0 blue.misc /= #20 blue.misc
execute if score #.temp0 blue.misc matches 1.. run return run title @s actionbar {"translate":"blue.tr.rally_cooldown","fallback":"This horn is on cooldown for %ss","color":"gray","with":[{"score":{"name":"#.temp0","objective":"blue.misc"},"color":"white"}],"italic":true}
execute unless score #.tr.rally_cooldown blue.config matches ..0 store result block 200600 2 200600 Items[{Slot:10b}].components."minecraft:custom_data".blue.use_timestamp int 1 run time query gametime
item replace entity @s weapon from block 200600 2 200600 container.10
execute store result storage blue:trims temp.id int 1 run scoreboard players get @s blue.id
execute as @a[distance=..32] run function blue:tr/delayed/cmd/trust/define/player
execute if data storage blue:trims item.Item.components{"minecraft:instrument":"minecraft:ponder_goat_horn"} run effect give @a[tag=blue.tr.trusted_player,distance=..32] night_vision 30 0 true
execute if data storage blue:trims item.Item.components{"minecraft:instrument":"minecraft:sing_goat_horn"} run effect give @a[tag=blue.tr.trusted_player,distance=..32] regeneration 30 0 true
execute if data storage blue:trims item.Item.components{"minecraft:instrument":"minecraft:seek_goat_horn"} run effect give @a[tag=blue.tr.trusted_player,distance=..32] speed 30 0 true
execute if data storage blue:trims item.Item.components{"minecraft:instrument":"minecraft:feel_goat_horn"} run effect give @a[tag=blue.tr.trusted_player,distance=..32] resistance 30 0 true
execute if data storage blue:trims item.Item.components{"minecraft:instrument":"minecraft:admire_goat_horn"} run effect give @a[tag=blue.tr.trusted_player,distance=..32] strength 30 0 true
execute if data storage blue:trims item.Item.components{"minecraft:instrument":"minecraft:call_goat_horn"} run effect give @a[tag=blue.tr.trusted_player,distance=..32] haste 30 0 true
execute if data storage blue:trims item.Item.components{"minecraft:instrument":"minecraft:yearn_goat_horn"} run effect give @a[tag=blue.tr.trusted_player,distance=..32] slow_falling 30 0 true
execute if data storage blue:trims item.Item.components{"minecraft:instrument":"minecraft:dream_goat_horn"} run effect give @a[tag=blue.tr.trusted_player,distance=..32] luck 30 0 true
execute positioned as @a[tag=blue.tr.trusted_player,distance=..32] run particle totem_of_undying ~ ~1 ~ 0.3 0.4 0.3 0 8
effect clear @a[tag=blue.tr.trusted_player,distance=..16] slowness
effect clear @a[tag=blue.tr.trusted_player,distance=..16] weakness
particle totem_of_undying ~ ~5 ~ 10 5 10 0.1 64 force
function #blue:tr/compat/rally
tag @a[tag=blue.tr.trusted_player] remove blue.tr.trusted_player