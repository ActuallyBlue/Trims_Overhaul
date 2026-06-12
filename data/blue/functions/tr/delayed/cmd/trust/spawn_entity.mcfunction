execute store result score @s blue.id run data get storage blue:trims temp.id
data modify entity @s data.trust_list set value []
tag @s add blue.tr.trust_list