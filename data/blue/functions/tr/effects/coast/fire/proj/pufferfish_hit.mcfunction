execute if score #.temp blue.misc matches 1 if entity @s[tag=blue.tr.coast.trophy] as @a[tag=blue.tr.current_tick] at @s run function blue:tr/effects/give_trophy
damage @s 5 blue:tr/pufferfish by @a[tag=blue.tr.current_tick,limit=1]
scoreboard players set #.temp blue.misc -99
particle rain ^ ^ ^-0.25 0.1 0.1 0.1 0 24
playsound entity.puffer_fish.hurt player @a[distance=..32]