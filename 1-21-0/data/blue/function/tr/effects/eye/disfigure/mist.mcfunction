execute if predicate blue:shared/is_sneaking run function blue:tr/effects/eye/disfigure/tp
particle large_smoke ~ ~ ~ 0 0 0 0.25 16
particle large_smoke ~ ~ ~ 0 0 0 0.25 16 force
particle sneeze ~ ~ ~ 0 0 0 0.25 128
particle sneeze ~ ~ ~ 0 0 0 0.25 64 force
particle sneeze ~ ~ ~ 0 0 0 0.25 64 force @a[scores={blue.particles=2..}]
particle sneeze ~ ~ ~ 0 0 0 0.25 128 normal @a[scores={blue.particles=2..}]
particle scrape ~ ~ ~ 0 0 0 28 200
particle scrape ~ ~ ~ 0 0 0 28 80 force
particle scrape ~ ~ ~ 0 0 0 28 80 force @a[scores={blue.particles=2..}]
particle scrape ~ ~ ~ 0 0 0 28 200 normal @a[scores={blue.particles=2..}]
particle glow_squid_ink ~ ~0.5 ~ 0 0 0 0.35 60
particle glow_squid_ink ~ ~0.5 ~ 0 0 0 0.35 30 force
particle glow_squid_ink ~ ~0.5 ~ 0 0 0 0.35 30 force @a[scores={blue.particles=2..}]
particle glow_squid_ink ~ ~0.5 ~ 0 0 0 0.35 60 normal @a[scores={blue.particles=2..}]
summon marker ~ ~ ~ {UUID:[I;-1318907857,100,0,1]}
execute store result storage blue:trims temp.id int 1 run scoreboard players get @s blue.id
execute as @e[type=!#blue:shared/peaceful,predicate=!blue:shared/gamemode,distance=0.01..14] run function blue:tr/effects/eye/disfigure/hit
kill b163102f-0-64-0-1
playsound entity.glow_squid.squirt player @a[tag=blue.tr.current_tick,limit=1] ~ ~ ~ 0 0.6 1
playsound entity.glow_squid.squirt player @a[tag=blue.tr.current_tick,limit=1] ~ ~ ~ 0 0.6 1
playsound entity.glow_squid.squirt player @a[distance=..50] ~ ~ ~ 2.5 0.6