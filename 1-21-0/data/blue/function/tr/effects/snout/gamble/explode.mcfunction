title @s actionbar {"translate":"subtitles.entity.generic.explode","color":"dark_red"}
execute as @e[type=!#blue:shared/no_ai,distance=..4] run damage @s 30 blue:tr/gamble by @a[tag=blue.tr.current_tick,limit=1]
execute as @e[type=!#blue:shared/no_ai,distance=4.01..8] run damage @s 24 blue:tr/gamble by @a[tag=blue.tr.current_tick,limit=1]
execute as @e[type=!#blue:shared/no_ai,distance=8.01..16] run damage @s 18 blue:tr/gamble by @a[tag=blue.tr.current_tick,limit=1]
playsound entity.generic.explode player @a[distance=..20] ~ ~ ~ 1 1.25
particle flame ~ ~ ~ 0 0 0 1 128
particle explosion_emitter