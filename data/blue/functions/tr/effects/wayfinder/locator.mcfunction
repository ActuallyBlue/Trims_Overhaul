particle enchant ~ ~1 ~ 0.2 0.3 0.2 0.1 2
execute facing entity @s feet positioned as @s run particle crit ~ ~0.5 ~ ^ ^ ^-10000000 0.00000012 0 force @s
execute summon marker run function blue:shared/shootfacing
execute store result score #x blue.misc run data get storage blue:shared Pos[0]
execute store result score #y blue.misc run data get storage blue:shared Pos[1]
execute store result score #z blue.misc run data get storage blue:shared Pos[2]
title @s actionbar [{"selector":"@p[gamemode=!spectator]","color":"gray"},{"text":": ","color":"dark_gray"},{"score":{"name":"#x","objective":"blue.misc"},"color":"#5A8EE8"}," ",{"score":{"name":"#y","objective":"blue.misc"},"color":"#516D9E"}," ",{"score":{"name":"#z","objective":"blue.misc"},"color":"#3D5F9C"}]