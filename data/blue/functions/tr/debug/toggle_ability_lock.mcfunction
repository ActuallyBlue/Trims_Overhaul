execute store success score #.temp blue.misc if entity @s[tag=blue.tr.abilities_locked]
execute if score #.temp blue.misc matches 0 run title @s actionbar {"translate":"blue.tr.abilities_locked","fallback":"Your abilities were locked by a server administrator","color":"gray"}
execute if score #.temp blue.misc matches 0 at @s run playsound block.chest.locked player @s ~ ~ ~ 1 1.1
execute if score #.temp blue.misc matches 0 run tag @s add blue.trim_disabled
execute if score #.temp blue.misc matches 0 run tag @s add blue.tr.abilities_locked
execute if score #.temp blue.misc matches 1 run title @s actionbar {"translate":"blue.tr.abilities_unlocked","fallback":"Your abilities were unlocked by a server administrator","color":"gray"}
execute if score #.temp blue.misc matches 1 at @s run playsound block.chest.locked player @s ~ ~ ~ 1 0.6
execute if score #.temp blue.misc matches 1 run tag @s remove blue.trim_disabled
execute if score #.temp blue.misc matches 1 run tag @s remove blue.tr.abilities_locked