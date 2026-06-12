execute as @e[distance=..5,type=enderman] run function blue:tr/effects/spire/origin/enderman
execute if dimension the_end run particle end_rod ~ ~0.8 ~ 0.2 0.3 0.2 0.02 2 normal
stopsound @s hostile entity.enderman.stare