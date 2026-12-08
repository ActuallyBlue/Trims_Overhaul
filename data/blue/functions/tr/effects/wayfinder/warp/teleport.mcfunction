scoreboard players operation @s blue.tr.primary_cooldown = #.tr.warp_cooldown blue.config
execute unless data storage blue:trims item.Item{id:"minecraft:compass"} run scoreboard players add @s[scores={blue.tr.primary_cooldown=200..}] blue.tr.primary_cooldown 200
execute at @e[tag=blue.tr.wayfinder.warp,predicate=blue:shared/id_link,type=marker,x=0,limit=1] run tp @s ~ ~ ~
execute unless entity @s[distance=1..] run scoreboard players operation @s blue.tr.primary_cooldown += @s blue.tr.primary_cooldown
execute unless entity @s[distance=1..] at @e[tag=blue.tr.wayfinder.warp,predicate=blue:shared/id_link,type=marker,limit=1] run tp @s ~ ~ ~
execute unless data storage blue:trims item.Item{id:"minecraft:compass"} at @s unless block ~ ~ ~ #blue:shared/passable run tp @s ~ ~1 ~
execute if entity @s[predicate=blue:tr/explorer,distance=10000..] run function blue:tr/effects/wayfinder/warp/far
particle enchant ~ ~9 ~ 0.3 6 0.3 0.1 128
execute at @s run particle enchant ~ ~9 ~ 0.3 6 0.3 0.1 128
playsound entity.enderman.teleport player @a[distance=..40] ~ ~ ~ 1.5 0.7
execute at @s run playsound entity.enderman.teleport player @a[distance=..40] ~ ~ ~ 1.5 0.7
scoreboard players set #.temp blue.misc 440
execute if data storage blue:trims item.Item{id:"minecraft:compass"} positioned ~ ~42 ~ run function blue:tr/effects/wayfinder/warp/raycast
execute if data storage blue:trims item.Item{id:"minecraft:compass"} at @s positioned ~ ~42 ~ run function blue:tr/effects/wayfinder/warp/raycast
execute if data storage blue:trims item.Item{id:"minecraft:compass"} at @s run summon lightning_bolt ~ ~-20 ~
execute unless data storage blue:trims item.Item{id:"minecraft:compass"} positioned ~ ~42 ~ run function blue:tr/effects/wayfinder/warp/raycast
execute unless data storage blue:trims item.Item{id:"minecraft:compass"} run playsound block.sculk.break master @a[distance=..20] ~ ~ ~ 0.9 0.5
execute unless data storage blue:trims item.Item{id:"minecraft:compass"} at @s run playsound block.sculk.break master @a[distance=..20] ~ ~ ~ 0.9 0.5
execute unless data storage blue:trims item.Item{id:"minecraft:compass"} at @s positioned ~ ~42 ~ run function blue:tr/effects/wayfinder/warp/raycast
scoreboard players reset @s blue.tr.primary_data
item modify entity @s[gamemode=!creative] weapon.offhand blue:shared/reduce_count
playsound entity.item.break player @s ~ -1000 ~ 0 1 1
execute at @s run forceload remove ~ ~
kill @e[tag=blue.tr.wayfinder.warp,predicate=blue:shared/id_link,type=marker]