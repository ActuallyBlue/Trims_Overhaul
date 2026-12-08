execute if score #.temp blue.misc matches 19..28 if score #.2 blue.misc matches 0 run particle item{item:"map"} ~ ~ ~ 1.2 1.2 1.2 0.02 2
execute if score #.temp blue.misc matches 33.. run particle poof ~ ~ ~ 1 1 1 0.02 3
execute if score #.temp blue.misc matches 33.. run particle item{item:"map"} ~ ~ ~ 2 2 2 0.05 3
execute if score #.temp blue.misc matches 2 run function blue:tr/completion/z/wayfinder/modify
execute if score #.temp blue.misc matches 7 as @e[tag=blue.tr.completion.wayfinder.compass,predicate=blue:shared/id_link,distance=..9,type=item_display,limit=1] at @s run function blue:tr/completion/z/wayfinder/modify
execute if score #.temp blue.misc matches 9 positioned as @a[predicate=blue:shared/id_link,limit=1] run particle enchant ~ ~2 ~ 0.3 0.4 0.3 10 300 force
execute if score #.temp blue.misc matches 11 as @e[tag=blue.tr.completion.wayfinder.fishing_rod,predicate=blue:shared/id_link,distance=..9,type=item_display,limit=1] at @s run function blue:tr/completion/z/wayfinder/modify
execute if score #.temp blue.misc matches 15 as @e[tag=blue.tr.completion.wayfinder.clock,predicate=blue:shared/id_link,distance=..9,type=item_display,limit=1] at @s run function blue:tr/completion/z/wayfinder/modify
execute if score #.temp blue.misc matches 32 positioned as @a[predicate=blue:shared/id_link,distance=..128,limit=1] run tp @e[tag=blue.tr.completion.wayfinder,predicate=blue:shared/id_link,distance=..9,type=item_display,limit=4] ~ ~1.3 ~
execute if score #.temp blue.misc matches 32 as @e[tag=blue.tr.completion.wayfinder,predicate=blue:shared/id_link,distance=..9,type=item_display,limit=4] run data merge entity @s {start_interpolation:0,transformation:{scale:[0.4f,0.4f,0.4f]}}
execute if score #.temp blue.misc matches 32 run playsound entity.item.pickup player @a[distance=..40] ~ ~ ~ 2 1.4
execute if score #.temp blue.misc matches 32 run return run playsound block.beacon.power_select player @a[distance=..40] ~ ~ ~ 2 1.2
execute if score #.temp blue.misc matches 42 run tp @s @a[predicate=blue:shared/id_link,distance=..128,limit=1]
execute unless score #.temp blue.misc matches 43 run return 0
execute as @a[predicate=blue:shared/id_link,limit=1] run function blue:tr/completion/wayfinder
playsound entity.firework_rocket.launch player @a[distance=..40] ~ ~ ~ 2 1.2
playsound item.lodestone_compass.lock player @a[distance=..40] ~ ~ ~ 2 1.5
particle item{item:"compass"} ~ ~1.4 ~ 0.4 0.4 0.4 0.8 40
particle poof ~ ~1.5 ~ 0.3 0.3 0.3 1.5 128 force
particle cloud ~ ~1 ~ 0.3 0.3 0.3 0.7 128 force
particle enchant ~ ~2 ~ 3 2 3 1 320
summon lightning_bolt ~ ~-20 ~
kill @e[tag=blue.tr.completion.wayfinder,predicate=blue:shared/id_link,type=item_display]