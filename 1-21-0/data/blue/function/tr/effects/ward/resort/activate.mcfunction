execute if score @s blue.tr.secondary_cooldown matches 1.. run return run function blue:tr/effects/display_secondary_cooldown
playsound block.sculk_shrieker.shriek player @a[distance=..20] ~ ~ ~ 0.75 1.5
scoreboard players set @s blue.tr.secondary_cooldown 300
execute store result score @s blue.tr.schedule_context run schedule function blue:tr/effects/ward/resort/aftershock 5t append
playsound entity.warden.heartbeat player @a[distance=..40] ~ ~ ~ 1.5 0.8
particle sculk_charge_pop ~ ~1 ~ 0.3 0.4 0.3 0 64
effect give @s instant_health 3 0 true
scoreboard players set #.temp blue.misc -10000
item modify entity @s[gamemode=!creative] armor.head blue:shared/damage
item modify entity @s[gamemode=!creative] armor.chest blue:shared/damage
item modify entity @s[gamemode=!creative] armor.legs blue:shared/damage
item modify entity @s[gamemode=!creative] armor.feet blue:shared/damage