item replace block 200600 2 200600 container.3 from entity @s armor.head
item replace block 200600 2 200600 container.2 from entity @s armor.chest
item replace block 200600 2 200600 container.1 from entity @s armor.legs
item replace block 200600 2 200600 container.0 from entity @s armor.feet
data modify storage blue:trims inventory set from block 200600 2 200600 Items
execute positioned ~ ~1.7 ~ run function blue:tr/inv/untrim/head with storage blue:trims inventory[{Slot:3b}].components."minecraft:trim"
execute positioned ~ ~1.25 ~ run function blue:tr/inv/untrim/chest with storage blue:trims inventory[{Slot:2b}].components."minecraft:trim"
execute positioned ~ ~0.75 ~ run function blue:tr/inv/untrim/legs with storage blue:trims inventory[{Slot:1b}].components."minecraft:trim"
execute positioned ~ ~0.25 ~ run function blue:tr/inv/untrim/feet with storage blue:trims inventory[{Slot:0b}].components."minecraft:trim"
playsound item.armor.equip_chain player @s ~ ~ ~ 1 0.6
item modify entity @s armor.head blue:shared/remove_trim
item modify entity @s armor.chest blue:shared/remove_trim
item modify entity @s armor.legs blue:shared/remove_trim
item modify entity @s armor.feet blue:shared/remove_trim