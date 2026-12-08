advancement revoke @s only blue:tr/ability/shoot_ballista req
execute unless score @s blue.tr.primary_data matches 480.. run title @s actionbar {"translate":"blue.tr.ballista_fail","fallback":"Ballista needs to be fully charged before firing","italic":true,"color":"gray"}
execute unless score @s blue.tr.primary_data matches 480.. run return 0
scoreboard players reset @s blue.tr.fourth_data
tag @s add blue.tr.current_tick
execute anchored eyes positioned ^ ^ ^ as @e[tag=!blue.tr.checked,distance=..2,type=arrow] run function blue:tr/effects/sentry/ballista/owner
execute unless score #.temp blue.misc matches -81234 unless score #.debug_temp blue.misc matches 5 run tag @s remove blue.tr.current_tick
execute unless score #.temp blue.misc matches -81234 unless score #.debug_temp blue.misc matches 5 run return 0
scoreboard players set @s blue.tr.primary_cooldown 140
function blue:tr/effects/sentry/refresh
scoreboard players operation #.temp blue.misc = @s blue.tr.third_data
execute anchored eyes positioned ^ ^ ^5 run function blue:tr/effects/sentry/ballista/cast
scoreboard players reset @s blue.tr.trophy_data
tag @s remove blue.tr.current_tick
playsound entity.dragon_fireball.explode player @a[distance=10..] ^ ^ ^2 2 1.5
playsound entity.dragon_fireball.explode player @a[distance=..10] ^ ^ ^2 1 1.5
playsound entity.firework_rocket.blast player @a[distance=..40] ^ ^ ^2 1.5 0.5
playsound entity.firework_rocket.launch player @s ^ ^ ^5 1 1.4
playsound entity.dragon_fireball.explode player @a[tag=blue.tr.sound_temp] ~ ~ ~ 0 1.5 0.3
tag @a[tag=blue.tr.sound_temp] remove blue.tr.sound_temp
tp @s ~ ~ ~ ~ ~-9