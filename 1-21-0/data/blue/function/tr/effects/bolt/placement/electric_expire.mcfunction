execute store result storage blue:trims temp.id int 1 run scoreboard players get @s blue.id
execute as @a[distance=..24] run function blue:tr/delayed/cmd/trust/define/player
execute as @a[distance=..14,tag=!blue.tr.trusted_player] at @s run tp @s ~ ~ ~ facing entity @e[distance=..32,sort=random,limit=1]
execute as @a[distance=..14,tag=!blue.tr.trusted_player] at @s run function blue:tr/effects/bolt/zap
tag @a[tag=blue.tr.trusted_player,distance=..24] remove blue.tr.trusted_player
playsound entity.lightning_bolt.impact player @a[distance=..20] ~ ~ ~ 1 2
function blue:tr/effects/flash {args:" ~ ~1 ~ 0.1 0.1 0.1 0 3"}
particle wax_off ~ ~ ~ 0 0 0 12 64 force
scoreboard players set #.electrified blue.misc 1