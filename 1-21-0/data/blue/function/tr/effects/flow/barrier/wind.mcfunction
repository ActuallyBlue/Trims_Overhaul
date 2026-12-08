execute store success score #.temp blue.misc if entity @s[type=breeze_wind_charge]
execute as @a[tag=blue.tr.current_tick,distance=..9,limit=1] run function blue:tr/effects/flow/barrier/give_absorb
playsound entity.breeze.inhale player @a[distance=..20] ~ ~ ~ 1 2
kill