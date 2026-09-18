advancement revoke @s only blue:tr/quests/vex/spawn
schedule function blue:tr/quests/vex/loop 1t
execute if score #.tr.vex_completed blue.config matches 2 unless entity @s[tag=blue.tr.vex] run return 0
execute if score #.tr.vex_completed blue.config matches 3 if entity @s[tag=blue.tr.vex] run return 0
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_vex=false}}] run return 0
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=true}}] run return 0
execute if entity @e[tag=blue.tr.quest.vex_passenger,predicate=blue:shared/id_link,limit=1,type=marker] run return 0
execute rotated ~ 0 positioned ^ ^ ^-9 positioned over motion_blocking_no_leaves if entity @s[distance=..14] run summon vindicator ~ ~ ~ {Tags:["blue.tr.vex","blue.tr.trim.vex","blue.tr.quest.vex_quest","smithed.entity","blue.tr.temp"],ArmorItems:[{},{id:emerald_ore,Count:1b},{},{}],ActiveEffects:[{Id:6,Amplifier:100,Duration:10},{Id:24,Duration:-1},{Id:14,Duration:-1},{Id:11,Duration:-1}],active_effects:[{id:instant_health,amplifier:100,duration:10},{id:glowing,duration:-1},{id:invisibility,duration:-1},{id:resistance,duration:-1}],CanJoinRaid:0b,ArmorDropChances:[0f,0f,0f,0f],HandDropChances:[0f,0f],HandItems:[{id:"minecraft:iron_axe",Count:1b},{id:"minecraft:iron_axe",Count:1b}],DeathTime:-40s,DeathLootTable:""}
execute rotated ~ 0 positioned ^ ^ ^-9 positioned over motion_blocking_no_leaves at @s[distance=14.01..] run summon vindicator ^ ^1 ^-2 {Tags:["blue.tr.vex","blue.tr.trim.vex","blue.tr.quest.vex_quest","smithed.entity","blue.tr.temp"],ArmorItems:[{},{id:emerald_ore,Count:1b},{},{}],ActiveEffects:[{Id:6,Amplifier:100,Duration:10},{Id:24,Duration:-1},{Id:14,Duration:-1},{Id:11,Duration:-1}],active_effects:[{id:instant_health,amplifier:100,duration:10},{id:glowing,duration:-1},{id:invisibility,duration:-1},{id:resistance,duration:-1}],CanJoinRaid:0b,ArmorDropChances:[0f,0f,0f,0f],HandDropChances:[0f,0f],HandItems:[{id:"minecraft:iron_axe",Count:1b},{id:"minecraft:iron_axe",Count:1b}],DeathTime:-40s,DeathLootTable:""}
summon marker ~ ~ ~ {Tags:["blue.tr.quest.vex_passenger"]}
effect give @e[tag=blue.tr.temp,distance=..12,limit=1,type=vindicator] health_boost infinite 10 true
scoreboard players operation @e[tag=blue.tr.quest.vex_passenger,predicate=!blue:shared/has_vehicle,distance=..1,limit=1,type=marker] blue.id = @s blue.id
ride @e[tag=blue.tr.quest.vex_passenger,predicate=!blue:shared/has_vehicle,distance=..1,limit=1,type=marker] mount @e[tag=blue.tr.temp,distance=..12,limit=1,type=vindicator]
execute if score #.difficulty blue.misc matches 3.. run effect give @e[tag=blue.tr.temp,distance=..12,limit=1,type=vindicator] resistance infinite 1
execute if score #.difficulty blue.misc matches 3.. run effect give @e[tag=blue.tr.temp,distance=..12,limit=1,type=vindicator] strength infinite 1
execute if score #.difficulty blue.misc matches 2 run effect give @e[tag=blue.tr.temp,distance=..12,limit=1,type=vindicator] strength infinite 0
damage @e[tag=blue.tr.temp,distance=..12,limit=1,type=vindicator] 0 blue:tr/sacrifice by @s
tag @e[tag=blue.tr.temp,distance=..12,limit=1,type=vindicator] remove blue.tr.temp
playsound entity.vex.charge player @a[distance=..40] ~ ~ ~ 1.5 0.5
playsound entity.vex.charge player @s ~ ~ ~ 2 0.5