particle cloud ~ ~-15 ~ 0.4 0.4 0.4 1 64
particle poof ~ ~-15 ~ 0.3 0.3 0.3 1.3 128
particle sweep_attack ~ ~-15 ~ 4 0.3 4 0 24
particle cloud ~ ~-15 ~ 0.4 0.4 0.4 1.6 256 force
particle gust_emitter_large ~ ~-15 ~ 0 0 0 0 1 force
particle trial_spawner_detection_ominous ~ ~-15.5 ~ 5 1 5 0 220 force
playsound item.mace.smash_ground_heavy player @a[distance=..64] ~ ~ ~ 3 1
playsound item.mace.smash_ground_heavy player @a[distance=..64] ~ ~ ~ 3 1
playsound entity.wind_charge.wind_burst player @a[distance=..50] ~ ~ ~ 2.5 0.7
execute as @a[predicate=blue:shared/id_link,limit=1] run return run function blue:tr/completion/flow