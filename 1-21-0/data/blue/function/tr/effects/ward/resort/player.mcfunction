tag @s add blue.tr.current_tick
execute as @e[type=!#blue:shared/peaceful,distance=0.01..3.5] run damage @s 20 player_attack by @a[tag=blue.tr.current_tick,limit=1]
tag @s remove blue.tr.current_tick
playsound entity.warden.attack_impact player @a ~ ~ ~ 5 0.5
particle sculk_charge_pop ~ ~1 ~ 0.3 0.4 0.3 0.3 128