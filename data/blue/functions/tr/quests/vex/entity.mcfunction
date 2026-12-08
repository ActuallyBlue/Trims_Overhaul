execute on passengers run scoreboard players operation #.link blue.id = @s blue.id
execute store success score #.temp blue.misc if entity @a[predicate=blue:shared/id_link,distance=..32,limit=1]
execute if score #.temp blue.misc matches 0 on passengers run kill
execute if score #.temp blue.misc matches 0 run data merge entity @s {ArmorItems:[{},{},{},{}],DeathTime:20s,Health:0f}
execute if score #.temp blue.misc matches 0 run return 0
scoreboard players add @s blue.tr.primary_data 1
scoreboard players set @s[scores={blue.tr.primary_data=-100}] blue.tr.primary_data -50
scoreboard players remove @s[scores={blue.tr.secondary_cooldown=1..}] blue.tr.secondary_cooldown 1
execute store success score @s blue.tr.secondary_data if entity @a[predicate=blue:shared/id_link,distance=..7,limit=1]
execute if block ~ ~ ~ cobweb align xyz positioned ~0.5 ~0.5 ~0.5 run function blue:tr/quests/vex/water
execute if block ~ ~1 ~ cobweb align xyz positioned ~0.5 ~0.5 ~0.5 run function blue:tr/quests/vex/water
execute if score @s[tag=blue.tr.vex.isolated] blue.tr.secondary_data matches 0 run function blue:tr/effects/vex/de-isolate
execute if score @s blue.tr.secondary_data matches 1 run function blue:tr/effects/vex/isolation
execute if score @s blue.tr.primary_data matches ..-188 run function blue:tr/quests/vex/lunging
execute unless score @s blue.tr.secondary_data matches 1 run particle crit ~ ~0.9 ~ 0.25 0.5 0.25 0 1
execute if score @s blue.tr.primary_data matches -15 run playsound entity.allay.item_thrown player @a[distance=..40] ~ ~ ~ 2 2
execute if score @s blue.tr.primary_data matches -15 run playsound entity.allay.item_thrown player @a[distance=..40] ~ ~ ~ 2 2
kill @e[distance=..5,tag=!smithed.entity,tag=!smithed.strict,type=iron_golem]
execute unless score #.60 blue.misc matches 49 run return 0
execute if score @s blue.tr.primary_data matches ..0 run return 0
scoreboard players set @s blue.tr.primary_data -202
execute facing entity @a[predicate=blue:shared/id_link,distance=..12,limit=1] eyes positioned 0.0 0 0.0 rotated ~ -16 positioned ^ ^ ^1.7 summon marker run function blue:shared/shootfacing
data modify entity @s Motion set from storage blue:shared Pos
execute if entity @s[tag=!blue.tr.vex.isolated] run playsound entity.vex.charge player @a[distance=..40] ~ ~ ~ 2 1.5
execute if entity @s[tag=blue.tr.vex.isolated] run playsound entity.vex.charge player @a[distance=..50] ~ ~ ~ 2.5 1
tag @s[tag=!blue.tr.vex.isolated] remove blue.tr.vex.isolated_lunge
tag @s[tag=blue.tr.vex.isolated] add blue.tr.vex.isolated_lunge