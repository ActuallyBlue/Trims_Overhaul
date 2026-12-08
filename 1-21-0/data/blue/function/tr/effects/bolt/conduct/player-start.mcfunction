scoreboard players set #.cast blue.misc 1
playsound entity.firework_rocket.twinkle player @a[distance=..8] ~ ~ ~ 0.75 1.25
playsound entity.firework_rocket.twinkle player @a[distance=8.01..24] ~ ~ ~ 1.5 1.25
function blue:tr/delayed/cmd/trust/define/main
execute positioned ^ ^ ^0.2 run function blue:tr/effects/bolt/conduct/player-step
tag @a[tag=blue.tr.trusted_player] remove blue.tr.trusted_player
tag @e[tag=blue.tr.hit,distance=..224] remove blue.tr.hit