execute if entity @s[tag=!blue.tr.deflectable,type=item] run return fail
execute if entity @s[type=#arrows,nbt={inBlockState:{}}] run return fail
execute if entity @s[tag=!blue.tr.shaper.tnt,type=tnt] run return fail
scoreboard players add @s[tag=blue.tr.dune.block,tag=!blue.tr.ward.deflected] blue.tr.combat 100
tag @s[type=#blue:tr/barrier_deflectable] add blue.tr.ward.deflected
execute if score #.temp blue.misc matches ..800 positioned 0.0 0 0.0 positioned ^ ^ ^1.2 summon marker run function blue:shared/shootfacing
execute if score #.temp blue.misc matches 801..1200 positioned 0.0 0 0.0 positioned ^ ^ ^1.6 summon marker run function blue:shared/shootfacing
execute if score #.temp blue.misc matches 1201..1600 positioned 0.0 0 0.0 positioned ^ ^ ^2 summon marker run function blue:shared/shootfacing
execute if score #.temp blue.misc matches 1601..2000 positioned 0.0 0 0.0 positioned ^ ^ ^2.4 summon marker run function blue:shared/shootfacing
execute if score #.temp blue.misc matches 2001.. positioned 0.0 0 0.0 positioned ^ ^ ^3 summon marker run function blue:shared/shootfacing
data modify entity @s Motion set from storage blue:shared Pos
scoreboard players set #.temp0 blue.misc 0
execute if entity @s[tag=blue.tr.ward_trophy] as @a[scores={blue.tr.current_trim=14},advancements={blue:tr/tags={ward_trophy=false}},predicate=blue:shared/id_link,limit=1] at @s run function blue:tr/effects/give_trophy
execute if score #.temp blue.misc matches ..800 store success score #.temp0 blue.misc run damage @s[type=!#blue:shared/peaceful] 4 blue:tr/kinetic by @a[scores={blue.tr.current_trim=14},predicate=blue:shared/id_link,limit=1]
execute if score #.temp blue.misc matches 801..1200 store success score #.temp0 blue.misc run damage @s[type=!#blue:shared/peaceful] 7 blue:tr/kinetic by @a[scores={blue.tr.current_trim=14},predicate=blue:shared/id_link,limit=1]
execute if score #.temp blue.misc matches 1201..1600 store success score #.temp0 blue.misc run damage @s[type=!#blue:shared/peaceful] 10 blue:tr/kinetic by @a[scores={blue.tr.current_trim=14},predicate=blue:shared/id_link,limit=1]
execute if score #.temp blue.misc matches 1601..2000 store success score #.temp0 blue.misc run damage @s[type=!#blue:shared/peaceful] 13 blue:tr/kinetic by @a[scores={blue.tr.current_trim=14},predicate=blue:shared/id_link,limit=1]
execute if score #.temp blue.misc matches 2001.. store success score #.temp0 blue.misc run damage @s[type=!#blue:shared/peaceful] 16 blue:tr/kinetic by @a[scores={blue.tr.current_trim=14},predicate=blue:shared/id_link,limit=1]
execute if score #.temp0 blue.misc matches 0 run return fail
execute if score #.temp blue.misc matches ..800 run playsound item.shield.block player @a[distance=..20] ~ ~ ~ 1 0.8
execute if score #.temp blue.misc matches 801..1200 run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 1.25 0.75
execute if score #.temp blue.misc matches 1201..1600 run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 1.5 0.7
execute if score #.temp blue.misc matches 1601..2000 run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 1.75 0.65
execute if score #.temp blue.misc matches 2001.. run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 2 0.6
particle enchanted_hit ~ ~1 ~ 0.3 0.5 0.3 0.4 24