tp ^ ^ ^0.9
kill @s[scores={blue.misc=15..}]
execute store success score #.temp blue.misc if entity @s[tag=blue.tr.coast.reverse]
execute if score #.temp blue.misc matches 0 run particle effect ~ ~ ~ 0.02 0.02 0.02 0 1 normal @a[scores={blue.particles=1..},distance=..64]
execute if score #.temp blue.misc matches 1 run particle instant_effect ~ ~ ~ 0.02 0.02 0.02 0 1 normal @a[scores={blue.particles=1..},distance=..64]
execute positioned ~-0.5 ~-0.5 ~-0.5 as @e[type=!#blue:shared/peaceful,tag=!blue.tr.current_tick,dx=0,sort=nearest,limit=1] positioned ~0.5 ~0.5 ~0.5 run function blue:tr/effects/coast/fire/proj/tropical/hit
execute if score #.temp blue.misc matches -99 run kill
execute if block ~ ~ ~ #blue:shared/passable if block ^ ^ ^0.3 #blue:shared/passable if block ^ ^ ^0.6 #blue:shared/passable run return 0
playsound item.bucket.fill player @a[distance=..20] ~ ~ ~ 0.9 2
particle splash ^ ^ ^-0.2 0.1 0.1 0.1 0 12
execute unless dimension the_nether run particle splash ^ ^ ^-0.2 0.1 0.1 0.1 0 20
kill