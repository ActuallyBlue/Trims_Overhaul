execute if score #.temp blue.misc matches 18.. if score #.2 blue.misc matches 0 run function blue:tr/completion/z/spire/leak
execute if score #.temp blue.misc matches 2 run playsound block.respawn_anchor.ambient player @a[distance=..40] ~ ~ ~ 2 0.7
execute if score #.temp blue.misc matches 2 run return run data merge entity @s {start_interpolation:0,transformation:{translation:[-1.6f,0.3f,-1.6f],scale:[3.2f,3.2f,3.2f]}}
execute if score #.temp blue.misc matches 20 run return run playsound block.respawn_anchor.ambient player @a[distance=..40] ~ ~ ~ 2 1.6
execute if score #.temp blue.misc matches 30 run return run playsound entity.turtle.egg_crack player @a[distance=..20] ~ ~ ~ 1 0.7
execute unless score #.temp blue.misc matches 54.. run return fail
execute as @a[predicate=blue:shared/id_link,limit=1] run function blue:tr/completion/spire
effect clear @a[predicate=blue:shared/id_link,limit=1] slowness
playsound block.respawn_anchor.set_spawn player @a[distance=..40] ~ ~ ~ 2 1
playsound block.respawn_anchor.set_spawn player @a[distance=..40] ~ ~ ~ 2 1
playsound block.end_portal.spawn player @a[distance=..40] ~ ~ ~ 1 0.9
particle dragon_breath ~ ~1.5 ~ 1.5 1 1.5 0.4 200 force
particle end_rod ~ ~1.5 ~ 0.5 0.5 0.5 1.1 190 force
particle reverse_portal ~ ~1.5 ~ 1 1 1 1 160
function blue:tr/effects/flash {args:" ~ ~0.5 ~"}
particle end_rod ~ ~ ~ 0.2 10 0.2 0 70
particle portal ~ ~1.3 ~ 0 0.3 0 2 200
particle witch ~ ~1.5 ~ 1 1 1 1 300
scoreboard players set @s blue.tr.primary_data 54
execute rotated 0 0 positioned ~ ~-0.15 ~ run function blue:tr/effects/spire/reversal/charge
kill