execute if block ~ ~ ~ dandelion run effect give @s saturation 6 0
execute if block ~ ~ ~ sunflower run effect give @s saturation 8 0
execute if block ~ ~ ~ poppy run effect give @s night_vision 10 0
execute if block ~ ~ ~ rose_bush run effect give @s night_vision 15 0
execute if block ~ ~ ~ blue_orchid run effect give @s saturation 6 0
execute if block ~ ~ ~ allium run effect give @s fire_resistance 6 0
execute if block ~ ~ ~ peony run effect give @s fire_resistance 9 0
execute if block ~ ~ ~ azure_bluet run effect give @s blindness 22 0
execute if block ~ ~ ~ red_tulip run effect give @s weakness 14 0
execute if block ~ ~ ~ orange_tulip run effect give @s weakness 14 0
execute if block ~ ~ ~ white_tulip run effect give @s weakness 14 0
execute if block ~ ~ ~ pink_tulip run effect give @s weakness 14 0
execute if block ~ ~ ~ lilac run effect give @s weakness 21 0
execute if block ~ ~ ~ oxeye_daisy run effect give @s regeneration 14 0
execute if block ~ ~ ~ cornflower run effect give @s jump_boost 10 0
execute if block ~ ~ ~ lily_of_the_valley run effect give @s poison 22 0
execute if block ~ ~ ~ wither_rose run effect give @s wither 14 0
execute if block ~ ~ ~ wither_rose run scoreboard players set #.temp blue.misc 0
execute if block ~ ~ ~ wither_rose as @e[tag=blue.tr.wild.tamed,distance=0.01..16] on owner if entity @s[tag=blue.tr.current_tick] run scoreboard players add #.temp blue.misc 1
execute if block ~ ~ ~ wither_rose if score #.temp blue.misc matches 7.. at @s[tag=blue.tr.current_tick] run function blue:tr/effects/give_trophy
execute if block ~ ~ ~ torchflower run effect give @s night_vision 10 0
function #blue:tr/compat/grass_trap
playsound block.flowering_azalea.break player @a[distance=..20] ~ ~ ~ 1 0.8
fill ~ ~ ~ ~ ~ ~ air destroy