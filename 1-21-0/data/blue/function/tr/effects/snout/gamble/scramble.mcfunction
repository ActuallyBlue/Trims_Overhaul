title @s actionbar {"translate":"blue.tr.gamble.scramble","fallback":"Scramble","color":"gray"}
execute positioned as @a[distance=..16,gamemode=!spectator,gamemode=!creative] run summon marker ~ ~ ~ {Tags:["blue.tr.gamble.scramble"]}
execute positioned as @e[type=!#blue:shared/no_ai,type=!player,type=!end_crystal,distance=..16,tag=!smithed.strict] run summon marker ~ ~ ~ {Tags:["blue.tr.gamble.scramble"]}
execute as @a[distance=..16,gamemode=!spectator,gamemode=!creative] at @e[tag=blue.tr.gamble.scramble,distance=..40,sort=random,limit=1,type=marker] run function blue:tr/effects/snout/gamble/scrambled
execute as @e[type=!#blue:shared/no_ai,type=!player,type=!end_crystal,distance=..16,tag=!smithed.strict] at @e[tag=blue.tr.gamble.scramble,distance=..40,sort=random,limit=1,type=marker] run function blue:tr/effects/snout/gamble/scrambled
playsound entity.illusioner.mirror_move player @a[distance=..40] ~ ~ ~ 2 1
kill @e[tag=blue.tr.gamble.scramble,type=marker]