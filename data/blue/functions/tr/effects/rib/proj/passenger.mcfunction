scoreboard players add @s blue.misc 1
execute if score @s blue.misc matches 40.. on vehicle run kill
kill @s[scores={blue.misc=40..}]
execute on vehicle store result entity @s Air byte 1 run scoreboard players get #.20 blue.misc
execute on vehicle run return 0
particle soul ~ ~ ~ 0.1 0.1 0.1 0.1 32
scoreboard players operation #.link blue.id = @s blue.id
effect clear @e[type=!#blue:shared/no_ai,distance=..5] wither
execute as @e[type=!#blue:shared/no_ai,predicate=!blue:shared/id_link,distance=..4] run damage @s 6 blue:tr/skull by @e[tag=blue.tr.rib.skull_mount,sort=nearest,limit=1,type=marker] from @a[scores={blue.tr.current_trim=6},predicate=blue:shared/id_link,limit=1]
effect give @e[type=!#blue:shared/no_ai,predicate=!blue:shared/id_link,distance=..4] wither 5 1
kill