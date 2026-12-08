effect give @s blindness 2 0
scoreboard players add @s[type=player,tag=!blue.tr.current_tick] blue.tr.fear 400
execute if entity @s[type=player] run function blue:tr/delayed/cmd/trust/define/player
execute store success score #.temp blue.misc if entity @s[tag=blue.tr.trusted_player]
execute if score #.temp blue.misc matches 1 run tag @s remove blue.tr.trusted_player
execute if score #.temp blue.misc matches 1 run return 0
execute if entity @s[tag=blue.tr.eye.scared] as @a[tag=blue.tr.current_tick,advancements={blue:tr/tags={eye_trophy=false}},limit=1] at @s run function blue:tr/effects/give_trophy
execute unless score @s blue.tr.fear matches 5000.. run scoreboard players add @s[type=!player] blue.tr.fear 600
damage @s 5 indirect_magic by b163102f-0-64-0-1 from @a[tag=blue.tr.current_tick,limit=1]
effect give @s blindness 8 0
effect give @s slowness 10 0
effect give @s glowing 10 0