execute if score #.temp0 blue.misc matches -10 run return 0
scoreboard players reset #.temp0 blue.misc
execute if entity @a[distance=..7,tag=!blue.tr.trusted_player,limit=1] summon marker run function blue:tr/effects/wild/trap/sting_cast
playsound block.grass.place block @a[tag=blue.tr.current_tick,limit=1] ~ -128 ~ 0 1.5 1
playsound block.grass.place block @a[distance=..20] ~ ~ ~ 0.7 1.5
scoreboard players set #.temp0 blue.misc -10
particle enchanted_hit ~ ~0.3 ~ 0 0 0 0.3 24
kill