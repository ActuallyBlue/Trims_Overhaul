execute unless block ~ ~ ~ crafting_table if entity @s[distance=..7] positioned ^ ^ ^0.1 run return run function blue:tr/quests/coast_cast
execute if block ~ ~ ~ crafting_table align xyz positioned ~0.5 ~0.5 ~0.5 run return run function blue:tr/completion/z/coast/start
execute at @s rotated ~ 0 positioned ^ ^ ^4 run function blue:tr/completion/z/coast/start