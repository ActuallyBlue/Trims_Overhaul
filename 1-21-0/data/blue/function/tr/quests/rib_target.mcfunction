particle flame ~ ~1.5 ~ 0.3 0.3 0.3 0.15 128 force
particle explosion ~ ~1.5 ~
team add blue.tr.rib
summon marker ~ ~ ~ {UUID:[I;-1318907857,100,0,1],Team:"blue.tr.rib"}
damage @s 105 blue:tr/gamble by b163102f-0-64-0-1 from @a[tag=blue.tr.temp,limit=1]
execute store result score #.temp blue.misc run data get entity @s Health
execute if score #.tr.rib_quest_execution blue.config >= #.temp blue.misc run damage @s 300 blue:tr/gamble by b163102f-0-64-0-1 from @a[tag=blue.tr.temp,limit=1]
execute if score #.tr.rib_quest_execution blue.config >= #.temp blue.misc run scoreboard players set #.temp blue.misc 0