scoreboard players set #.temp blue.misc -5224
execute as @a[distance=..1.2,tag=!blue.tr.wild.cd,tag=!blue.tr.trusted_player,gamemode=!spectator,gamemode=!creative,limit=1] positioned ~-1.5 ~-1 ~-1.5 at @s[dy=1,dx=2,dz=2] run function blue:tr/effects/wild/trap/activated
execute unless block ~ ~-0.3 ~ #blue:trims/trap_placeable run return run function blue:tr/effects/wild/trap/broken
particle dust_color_transition{from_color:[0.1f,0.7f,0.2f],scale:0.4f,to_color:[0f,0.4f,0f]} ~ ~0.1 ~ 0.3 0.3 0.3 0 1
tp @s ~ ~-1.25 ~ ~14 0
particle falling_spore_blossom ^ ^0.3 ^0.5 0 0 0 0 2 normal @a[tag=blue.tr.current_tick,distance=..32,tag=blue.tr.trusted_player,limit=1]
particle falling_spore_blossom ^ ^0.3 ^-0.5 0 0 0 0 2 normal @a[tag=blue.tr.current_tick,distance=..32,tag=blue.tr.trusted_player,scores={blue.particles=1..},limit=1]
execute if score #.temp blue.misc matches -5224 run return fail
schedule function blue:tr/effects/wild/trap/bind-loop 1t
scoreboard players operation @s blue.tr.died = @s blue.id
scoreboard players operation @s blue.id = #.temp blue.misc
tag @s add blue.tr.wild.bind-entity
tag @s remove blue.tr.wild.trap
tp @s ~ ~ ~ 0 90