execute if score #.tr.no_force_update blue.config matches 1 run return 0
item replace block 200600 2 200600 container.12 from entity @s armor.legs
execute if block 200600 2 200600 barrel run item replace entity @s armor.legs with air
advancement grant @s only blue:tr/inv_checks
item replace entity @s armor.legs from block 200600 2 200600 container.12
advancement grant @s only blue:tr/inv_checks