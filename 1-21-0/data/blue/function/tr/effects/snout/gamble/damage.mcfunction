title @s actionbar {"translate":"blue.tr.gamble.damage","fallback":"Damage","color":"gray"}
playsound entity.player.attack.crit player @a[distance=..40] ~ ~ ~ 1.5 0.8
execute positioned as @a[distance=..10,gamemode=!spectator,gamemode=!creative] run particle damage_indicator ~ ~0.2 ~ 0.3 0.2 0.3 0 8
execute as @e[type=!#blue:shared/no_ai,distance=0.01..10] run damage @s 2 blue:tr/gamble by @a[tag=blue.tr.current_tick,limit=1]
damage @s 9 blue:tr/gamble by @s