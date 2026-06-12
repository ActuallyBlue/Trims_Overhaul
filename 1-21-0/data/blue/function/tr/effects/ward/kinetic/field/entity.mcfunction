scoreboard players add @s blue.misc 1
schedule function blue:tr/effects/ward/kinetic/field/loop 1t
execute unless score @s blue.misc matches 20.. run return fail
tp @s ~ ~ ~ ~2.5 ~
scoreboard players operation #.link blue.id = @s blue.id
execute store result storage blue:trims temp.id int 1 run scoreboard players get @s blue.id
execute as @a[distance=..24] run function blue:tr/delayed/cmd/trust/define/player
execute if score @s blue.tr.damage_blocked matches ..800 run function blue:tr/effects/ward/kinetic/field/1
execute if score @s blue.tr.damage_blocked matches 801..1200 run function blue:tr/effects/ward/kinetic/field/2
execute if score @s blue.tr.damage_blocked matches 1201..1600 run function blue:tr/effects/ward/kinetic/field/3
execute if score @s blue.tr.damage_blocked matches 1601..2000 run function blue:tr/effects/ward/kinetic/field/4
execute if score @s blue.tr.damage_blocked matches 2001.. run tp @s ~ ~ ~ ~3 ~
execute if score @s blue.tr.damage_blocked matches 2001.. run function blue:tr/effects/ward/kinetic/field/5
tag @a[tag=blue.tr.trusted_player] remove blue.tr.trusted_player