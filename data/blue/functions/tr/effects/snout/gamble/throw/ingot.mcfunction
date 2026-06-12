playsound block.nether_gold_ore.break player @s ~ ~ ~ 2 1.25
damage @s 6 player_attack by @a[scores={blue.tr.current_trim=10},predicate=blue:shared/id_link,limit=1]
scoreboard players set #.temp blue.misc -6624
effect give @s slowness 1 2 true