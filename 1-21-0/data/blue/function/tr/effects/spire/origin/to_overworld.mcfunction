advancement revoke @s only blue:tr/ability/spire_land req
scoreboard players operation #.temp blue.misc = @s blue.tr.primary_data
execute if score #.temp blue.misc matches ..-3600 run effect clear @s slow_falling
execute if score #.temp blue.misc matches ..-3600 run scoreboard players set @s blue.tr.primary_data -600
particle end_rod ~ ~1 ~ 0.2 0.3 0.2 0.1 32 force
particle reverse_portal ~ ~ ~ 0.3 0.5 0.3 0.5 240 force
playsound entity.illusioner.mirror_move player @a[x=0] ~ -20 ~ 16 0.5
execute in overworld run tp @s ~ 375 ~
execute in overworld run particle reverse_portal ~ 375 ~ 0.3 0.4 0.3 0.2 200 force
execute in overworld run playsound entity.illusioner.mirror_move player @s ~ 380 ~ 10 0.5
effect give @s resistance 40 78 true
effect give @s glowing 8 0 true
execute if score #.spire.aperture blue.config matches 2 run return fail
execute if entity @e[tag=blue.tr.spire.aperture,type=marker,distance=..32,limit=1] run return fail
forceload add ~ ~
particle end_rod ~ ~32 ~ 0.2 24 0.2 0.1 128 force
summon marker ~ ~ ~ {Tags:["smithed.entity","smithed.strict","blue.tr.spire.aperture"]}
execute if score #.temp blue.misc matches ..-3600 run scoreboard players set @e[tag=blue.tr.spire.aperture,type=marker,distance=..0.1,limit=1] blue.misc -200
playsound block.end_portal.spawn player @a[x=0] ~ -30 ~ 16 1
schedule function blue:tr/effects/spire/aperture/find 1t
execute in the_end run summon lightning_bolt ~ ~-16 ~
execute in overworld run summon lightning_bolt ~ 385 ~