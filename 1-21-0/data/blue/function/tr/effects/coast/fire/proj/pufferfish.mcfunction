tp ^ ^ ^1.2
kill @s[scores={blue.misc=5..}]
particle bubble_pop ~ ~ ~ 0.02 0.02 0.02 0 1 normal @a[scores={blue.particles=1..},distance=..64]
execute store success score #.temp blue.misc if entity @s[tag=blue.tr.extra]
execute positioned ~-0.5 ~-0.5 ~-0.5 as @n[type=!#blue:shared/peaceful,tag=!blue.tr.current_tick,dx=0] positioned ~0.5 ~0.5 ~0.5 run function blue:tr/effects/coast/fire/proj/pufferfish_hit
execute if score #.temp blue.misc matches -99 run function blue:tr/effects/coast/fire/proj/kill
execute if block ~ ~ ~ #blue:shared/passable if block ^ ^ ^0.3 #blue:shared/passable if block ^ ^ ^0.6 #blue:shared/passable if block ^ ^ ^0.9 #blue:shared/passable run return fail
playsound item.bucket.fill player @a[distance=..20] ~ ~ ~ 0.9 2
particle splash ^ ^ ^-0.2 0.1 0.1 0.1 0 12
execute unless dimension the_nether run particle splash ^ ^ ^-0.2 0.1 0.1 0.1 0 16
kill