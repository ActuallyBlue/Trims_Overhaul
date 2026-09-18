scoreboard players reset @s blue.tr.primary_data
scoreboard players set @s blue.tr.primary_cooldown 100
playsound block.respawn_anchor.deplete block @a[distance=..20] ~ ~ ~ 1 2
stopsound @a[distance=..24] player block.portal.travel
stopsound @a[distance=..24] player block.sculk_shrieker.shriek
effect clear @s darkness
scoreboard players operation #.link blue.id = @s blue.id
execute at @e[tag=blue.tr.wayfinder.warp,predicate=blue:shared/id_link,type=marker,limit=1] run forceload remove ~ ~
kill @e[tag=blue.tr.wayfinder.warp,predicate=blue:shared/id_link,type=marker,limit=1]