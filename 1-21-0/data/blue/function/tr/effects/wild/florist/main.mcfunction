tag @s add blue.tr.wild.florist
execute positioned ^ ^ ^1 store success score #.temp blue.misc run tp @e[tag=blue.tr.wild.florist_hitbox,predicate=blue:shared/id_link,limit=1,type=interaction] ~ ~-0.2 ~
execute unless score #.temp blue.misc matches 1 unless entity @e[tag=blue.tr.wild.florist_hitbox,predicate=blue:shared/id_link,limit=1,type=interaction] positioned ^ ^ ^1 positioned ~ ~-0.2 ~ summon interaction run function blue:tr/effects/wild/florist/spawn_interaction
execute positioned ^ ^ ^1 as @e[tag=blue.tr.wild.florist_hitbox,predicate=blue:shared/id_link,distance=..5,nbt={interaction:{}},limit=1,type=interaction] on target if entity @s[tag=blue.tr.current_tick] run scoreboard players set #.temp blue.misc -1
execute unless score #.temp blue.misc matches -1 run return fail
scoreboard players set @s blue.tr.secondary_cooldown 30
kill @e[tag=blue.tr.wild.florist_hitbox,predicate=blue:shared/id_link,type=interaction]
effect give @s saturation 1 0
execute if items entity @s weapon dandelion run effect give @s saturation 3 0
execute if items entity @s weapon poppy run effect give @s night_vision 5 0
execute if items entity @s weapon blue_orchid run effect give @s saturation 4 0
execute if items entity @s weapon allium run effect give @s fire_resistance 3 0
execute if items entity @s weapon azure_bluet run effect give @s blindness 11 0
execute if items entity @s weapon red_tulip run effect give @s weakness 7 0
execute if items entity @s weapon orange_tulip run effect give @s weakness 7 0
execute if items entity @s weapon white_tulip run effect give @s weakness 7 0
execute if items entity @s weapon pink_tulip run effect give @s weakness 7 0
execute if items entity @s weapon oxeye_daisy run effect give @s regeneration 7 0
execute if items entity @s weapon cornflower run effect give @s jump_boost 5 0
execute if items entity @s weapon lily_of_the_valley run effect give @s poison 11 0
execute if items entity @s weapon wither_rose run effect give @s night_vision 7 0
execute if items entity @s weapon torchflower run effect give @s night_vision 5 0
function blue:tr/effects/wild/florist/extra
item modify entity @s[gamemode=!creative] weapon blue:shared/reduce_count
playsound block.flowering_azalea.break player @a ~ ~ ~ 0.7 0.5
playsound block.flowering_azalea.break player @a ~ ~ ~ 0.7 0.5
playsound block.flowering_azalea.break player @a ~ ~ ~ 0.7 0.5
playsound entity.generic.eat player @a ~ ~ ~ 0.7 1.5
particle composter ^ ^ ^0.5 0.1 0.1 0.1 0 8