scoreboard players operation #.link blue.id = @s blue.id
kill
playsound event.mob_effect.trial_omen player @a[distance=..40] ~ ~ ~ 1.5 0.6
playsound entity.illusioner.cast_spell player @a[distance=..46] ~ ~ ~ 3 0.5
playsound entity.evoker.cast_spell player @a[distance=..46] ~ ~ ~ 3 0.5
particle glow_squid_ink ~ ~1 ~ 0 0 0 1 128 force
particle glow_squid_ink ~ ~1 ~ 0 0 0 1 128 normal @a[scores={blue.particles=1..}]
particle glow_squid_ink ~ ~1 ~ 0 0 0 1 128 force @a[scores={blue.particles=2..}]
particle scrape ~ ~1 ~ 0 0 0 25 128 force
particle scrape ~ ~1 ~ 0 0 0 25 128 normal @a[scores={blue.particles=1..}]
particle scrape ~ ~1 ~ 0 0 0 25 128 force @a[scores={blue.particles=2..}]
execute as @a[gamemode=!spectator,gamemode=!creative,predicate=!blue:shared/id_link,distance=..16] at @s run function blue:tr/effects/snout/gamble/halt/freeze
execute as @e[type=!#blue:shared/no_ai,type=!player,type=!end_crystal,tag=!smithed.strict,distance=0.01..16] at @s run function blue:tr/effects/snout/gamble/halt/freeze
execute if entity @e[type=!#blue:shared/no_ai,tag=!smithed.strict,distance=0.01..16,limit=1] run summon area_effect_cloud ~ ~ ~ {Rotation:[0,180],Radius:0,Duration:340,Tags:["blue.tr.snout.center"],custom_particle:{type:"block",block_state:"air"},Particle:{type:"block",block_state:"air"}}
schedule function blue:tr/effects/snout/gamble/halt/loop 1t