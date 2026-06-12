advancement revoke @s only blue:tr/ability/wild_tame req
tag @s add blue.tr.current_tick
execute as @e[type=#blue:shared/peaceful,distance=..6] unless score @s blue.misc matches -721 run function blue:tr/effects/wild/tame/effect
tag @s remove blue.tr.current_tick