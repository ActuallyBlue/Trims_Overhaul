item replace block 200600 2 200600 container.10 from entity @s armor.chest
data modify storage blue:trims temp.elytra set from block 200600 2 200600 Items[{Slot:10b}]
execute if data storage blue:trims temp.elytra.tag.Trim{} run return 0
data modify storage blue:trims temp.elytra.tag.Trim set from storage blue:trims temp.elytra.tag.armElyData.chestplate.tag.Trim
data remove storage blue:trims temp.elytra.tag.armElyData.chestplate.tag.Trim
data modify block 200600 2 200600 Items[{Slot:10b}] set from storage blue:trims temp.elytra
item replace entity @s armor.chest from block 200600 2 200600 container.10