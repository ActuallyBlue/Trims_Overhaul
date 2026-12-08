data merge entity @s {start_interpolation:0,block_state:{id:copper_bulb,Properties:{lit:"true"},properties:{id:copper_bulb,lit:"true"}},transformation:{scale:[0.6,0.6,0.6],translation:[-0.3,-0.3,-0.3]}}
$playsound block.copper_bulb.turn_on player @a[distance=..40] ~ ~ ~ 2 $(pitch)
particle trial_spawner_detection ~ ~ ~ 0.3 0.6 0.3 0 40
particle electric_spark ~ ~ ~ 0.4 0.4 0.4 0.1 24
particle wax_on ~ ~ ~ 0.4 0.4 0.4 0 14 force