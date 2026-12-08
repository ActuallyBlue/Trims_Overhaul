execute if score #.debug_temp blue.misc matches 3 as @e[type=#blue:tr/disfigurable,distance=..4] positioned as @s run function blue:tr/effects/eye/disfigure/explode
execute positioned ^ ^ ^1 if block ~ ~ ~ #blue:shared/passable if entity @s[distance=..128] run return run function blue:tr/debug/z/blue_cast
execute if score #.debug_temp blue.misc matches 0 summon minecart run return run function blue:tr/effects/silence/vortex/entity
execute if score #.debug_temp blue.misc matches 1 run scoreboard players set @s blue.tr.primary_data 70
execute if score #.debug_temp blue.misc matches 1 if predicate blue:shared/is_sneaking positioned ~ ~10 ~ summon minecart rotated 0 0 positioned ~ ~-1.75 ~ run function blue:tr/effects/spire/reversal/charge
execute if score #.debug_temp blue.misc matches 1 unless predicate blue:shared/is_sneaking summon minecart rotated 0 0 positioned ~ ~-0.25 ~ run function blue:tr/effects/spire/reversal/charge
execute if score #.debug_temp blue.misc matches 1 if predicate blue:shared/is_sneaking run scoreboard players set #.temp0 blue.misc -7412
execute if score #.debug_temp blue.misc matches 1 run function blue:tr/effects/spire/reversal/release
execute if score #.debug_temp blue.misc matches 1 run scoreboard players reset #.temp0 blue.misc
execute if score #.debug_temp blue.misc matches 1 run return run kill @e[scores={blue.tr.primary_data=70},type=minecart,distance=..64]
execute if score #.debug_temp blue.misc matches 2 run data modify storage blue:trims item.Item.id set value "minecraft:recovery_compass"
execute if score #.debug_temp blue.misc matches 2 if predicate blue:shared/is_sneaking run data modify storage blue:trims item.Item.id set value "minecraft:compass"
execute if score #.debug_temp blue.misc matches 2 run summon marker ~ ~ ~ {Tags:["blue.tr.wayfinder.warp","blue.tr.debug.entity"]}
execute if score #.debug_temp blue.misc matches 2 run scoreboard players operation @e[tag=blue.tr.debug.entity,distance=..1,type=marker,limit=1] blue.id = #.link blue.id
execute if score #.debug_temp blue.misc matches 2 at @s run function blue:tr/effects/wayfinder/warp/teleport
execute if score #.debug_temp blue.misc matches 2 run return run kill @e[type=lightning_bolt,distance=..32]
execute if score #.debug_temp blue.misc matches 4 unless predicate blue:shared/is_sneaking run function blue:tr/effects/snout/gamble/axe/start
execute if score #.debug_temp blue.misc matches 4 unless predicate blue:shared/is_sneaking run tag @e[tag=blue.tr.gamble.axe,predicate=blue:shared/id_link,type=item_display,distance=..0.1,limit=1] add blue.tr.debug.entity
execute if score #.debug_temp blue.misc matches 4 if predicate blue:shared/is_sneaking run function blue:tr/effects/snout/gamble/halt/start