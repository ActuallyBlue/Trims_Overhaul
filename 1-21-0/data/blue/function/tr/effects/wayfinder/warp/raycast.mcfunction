particle reverse_portal ^ ^ ^1.25 0 0 0 0.01 1 force
scoreboard players remove #.temp blue.misc 1
execute if score #.temp blue.misc matches ..200 run function blue:tr/effects/wayfinder/warp/inner_particles
execute if score #.temp blue.misc matches 1.. positioned ~ ~-0.1 ~ rotated ~6 0 run return run function blue:tr/effects/wayfinder/warp/raycast
execute unless data storage blue:trims item.Item{id:"minecraft:compass"} run particle sculk_charge_pop ~ ~2.8 ~ 0.3 0.4 0.3 0.1 64
execute if data storage blue:trims item.Item{id:"minecraft:compass"} run particle firework ~ ~2.8 ~ 0.3 0.4 0.3 0.1 48
execute positioned ~ ~1.5 ~ run function blue:tr/effects/flash {args:" ~ ~0.5 ~"}
scoreboard players set #.temp blue.misc 440