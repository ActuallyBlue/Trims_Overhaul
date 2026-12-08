execute if score #.temp blue.misc matches 1..35 positioned as @a[predicate=blue:shared/id_link,distance=..128,limit=1] run tp @e[tag=blue.tr.completion.ward,predicate=blue:shared/id_link] ~ ~ ~
execute if score #.temp blue.misc matches 36.. as @e[tag=blue.tr.completion.ward.shield,predicate=blue:shared/id_link,distance=..24,type=item_display] at @s run tp @s ^ ^ ^0.3
execute if score #.temp blue.misc matches 33.. at @e[tag=blue.tr.completion.ward.shield,predicate=blue:shared/id_link,distance=..24,type=item_display] positioned ~ ~1 ~ run particle smoke ^ ^ ^1.5 0.3 0.4 0.3 0 2 force
execute if score #.temp blue.misc matches 22..35 if score #.2 blue.misc matches 0 run particle electric_spark ~ ~1.3 ~ 2.4 0.5 2.4 0.05 6
execute if score #.temp blue.misc matches 22..35 if score #.2 blue.misc matches 0 run function blue:tr/completion/z/ward/dust
execute if score #.temp blue.misc matches 3 run data merge entity @e[tag=blue.tr.completion.ward.s1,predicate=blue:shared/id_link,distance=..24,type=item_display,limit=1] {start_interpolation:0,transformation:{scale:[2,2,2],translation:[0,1,2]}}
execute if score #.temp blue.misc matches 6 rotated 0 0 positioned ^ ^1 ^2.25 run function blue:tr/completion/z/ward/reveal
execute if score #.temp blue.misc matches 6 rotated 0 0 positioned ^ ^1 ^2.25 run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 2 0.5
execute if score #.temp blue.misc matches 6 run data merge entity @e[tag=blue.tr.completion.ward.s2,predicate=blue:shared/id_link,distance=..24,type=item_display,limit=1] {start_interpolation:0,transformation:{scale:[2,2,2],translation:[0,1,2]}}
execute if score #.temp blue.misc matches 9 rotated 45 0 positioned ^ ^1 ^2.25 run function blue:tr/completion/z/ward/reveal
execute if score #.temp blue.misc matches 9 rotated 45 0 positioned ^ ^1 ^2.25 run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 2 0.6
execute if score #.temp blue.misc matches 9 run data merge entity @e[tag=blue.tr.completion.ward.s3,predicate=blue:shared/id_link,distance=..24,type=item_display,limit=1] {start_interpolation:0,transformation:{scale:[2,2,2],translation:[0,1,2]}}
execute if score #.temp blue.misc matches 12 rotated 90 0 positioned ^ ^1 ^2.25 run function blue:tr/completion/z/ward/reveal
execute if score #.temp blue.misc matches 12 rotated 90 0 positioned ^ ^1 ^2.25 run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 2 0.6
execute if score #.temp blue.misc matches 12 run data merge entity @e[tag=blue.tr.completion.ward.s4,predicate=blue:shared/id_link,distance=..24,type=item_display,limit=1] {start_interpolation:0,transformation:{scale:[2,2,2],translation:[0,1,2]}}
execute if score #.temp blue.misc matches 15 rotated 135 0 positioned ^ ^1 ^2.25 run function blue:tr/completion/z/ward/reveal
execute if score #.temp blue.misc matches 15 rotated 135 0 positioned ^ ^1 ^2.25 run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 2 0.7
execute if score #.temp blue.misc matches 15 run data merge entity @e[tag=blue.tr.completion.ward.s5,predicate=blue:shared/id_link,distance=..24,type=item_display,limit=1] {start_interpolation:0,transformation:{scale:[2,2,2],translation:[0,1,2]}}
execute if score #.temp blue.misc matches 18 rotated 180 0 positioned ^ ^1 ^2.25 run function blue:tr/completion/z/ward/reveal
execute if score #.temp blue.misc matches 18 rotated 180 0 positioned ^ ^1 ^2.25 run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 2 0.8
execute if score #.temp blue.misc matches 18 run data merge entity @e[tag=blue.tr.completion.ward.s6,predicate=blue:shared/id_link,distance=..24,type=item_display,limit=1] {start_interpolation:0,transformation:{scale:[2,2,2],translation:[0,1,2]}}
execute if score #.temp blue.misc matches 21 rotated 225 0 positioned ^ ^1 ^2.25 run function blue:tr/completion/z/ward/reveal
execute if score #.temp blue.misc matches 21 rotated 225 0 positioned ^ ^1 ^2.25 run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 2 0.9
execute if score #.temp blue.misc matches 21 run data merge entity @e[tag=blue.tr.completion.ward.s7,predicate=blue:shared/id_link,distance=..24,type=item_display,limit=1] {start_interpolation:0,transformation:{scale:[2,2,2],translation:[0,1,2]}}
execute if score #.temp blue.misc matches 24 rotated 270 0 positioned ^ ^1 ^2.25 run function blue:tr/completion/z/ward/reveal
execute if score #.temp blue.misc matches 24 rotated 270 0 positioned ^ ^1 ^2.25 run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 2 1.0
execute if score #.temp blue.misc matches 24 run data merge entity @e[tag=blue.tr.completion.ward.s8,predicate=blue:shared/id_link,distance=..24,type=item_display,limit=1] {start_interpolation:0,transformation:{scale:[2,2,2],translation:[0,1,2]}}
execute if score #.temp blue.misc matches 27 rotated 315 0 positioned ^ ^1 ^2.25 run function blue:tr/completion/z/ward/reveal
execute if score #.temp blue.misc matches 27 rotated 315 0 positioned ^ ^1 ^2.25 run playsound item.shield.block player @a[distance=..40] ~ ~ ~ 2 1.1
execute if score #.temp blue.misc matches 51 as @e[tag=blue.tr.completion.ward.shield,predicate=blue:shared/id_link,distance=..24,type=item_display] run data merge entity @s {start_interpolation:0,transformation:{scale:[0,0,0]}}
execute if score #.temp blue.misc matches 56 run kill @e[tag=blue.tr.completion.ward,predicate=blue:shared/id_link]
execute unless score #.temp blue.misc matches 36 run return 0
particle crit ~ ~1.2 ~ 0.5 0.5 0.5 2 256
particle electric_spark ~ ~1.2 ~ 0.4 0.4 0.4 5 128 force
particle sculk_charge_pop ~ ~1 ~ 0.3 0.4 0.3 0.3 128 force
playsound item.shield.break player @a[distance=..40] ~ ~ ~ 2 0.5
playsound item.shield.block player @a[distance=..40] ~ ~ ~ 2 0.5
playsound entity.minecart.riding player @a[distance=..32] ~ ~ ~ 1.5 2
execute as @a[predicate=blue:shared/id_link,limit=1] run function blue:tr/completion/ward
scoreboard players set #.cast blue.misc 0
scoreboard players set #.temp blue.misc 1202
execute anchored feet rotated ~ 0 positioned ^2.25 ^ ^-0.1 run function blue:tr/effects/ward/kinetic/field/expand
function blue:tr/effects/ward/resort/aftershock