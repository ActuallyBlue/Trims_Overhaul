scoreboard players set #.cast blue.misc 1
execute if entity @s[tag=blue.tr.bolt.electrified] run function blue:tr/effects/bolt/conduct/electrified
execute if entity @s[tag=!blue.tr.bolt.electrified] run summon marker ~ ~ ~ {Tags:["smithed.entity","smithed.strict","blue.tr.bolt.block"]}
execute if entity @s[tag=!blue.tr.bolt.electrified] run playsound entity.firework_rocket.twinkle player @a[distance=..20] ~ ~ ~ 0.75 1.5
execute as @e[tag=blue.tr.bolt.block,distance=..1,type=marker] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
function blue:tr/delayed/cmd/trust/define/main
execute positioned ^ ^ ^0.2 run function blue:tr/effects/bolt/conduct/throw-step
tag @a[tag=blue.tr.trusted_player] remove blue.tr.trusted_player
tag @e[tag=blue.tr.hit,distance=..256] remove blue.tr.hit
scoreboard players reset #.electrified blue.misc