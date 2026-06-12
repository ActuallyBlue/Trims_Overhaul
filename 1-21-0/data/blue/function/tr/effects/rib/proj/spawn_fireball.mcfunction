kill @e[tag=blue.tr.rib.hitbox,predicate=blue:shared/id_link,type=interaction]
summon small_fireball ^ ^ ^2 {acceleration_power:0.0225d,Tags:["blue.tr.rib.fireball","blue.tr.entity"]}
execute positioned ^ ^ ^2 as @e[tag=blue.tr.rib.fireball,type=small_fireball,distance=..1] unless score @s blue.id matches 1.. run scoreboard players operation @s blue.id = #.link blue.id
scoreboard players set @s blue.tr.primary_cooldown 110
execute if predicate {"condition":"location_check","predicate":{"structures":"fortress"}} run scoreboard players set @s blue.tr.primary_cooldown 70
playsound entity.blaze.shoot player @a ~ ~ ~ 1.5 1.6
execute positioned 0.0 0 0.0 positioned ^ ^ ^2.25 summon marker run function blue:shared/shootfacing
data modify entity @e[tag=blue.tr.rib.fireball,predicate=blue:shared/id_link,type=small_fireball,distance=..4,limit=1] Motion set from storage blue:shared Pos
particle flame ^ ^ ^5 0.1 0.1 0.1 0.06 6