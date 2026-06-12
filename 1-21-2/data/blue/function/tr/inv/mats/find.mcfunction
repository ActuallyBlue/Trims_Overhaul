execute if items entity @s armor.* *[damage~{durability:{max:10}},trim] run function blue:tr/inv/mats/dura/any_low
execute store result score #.armor_temp blue.misc run data get storage blue:trims armor
execute if score #.armor_temp blue.misc matches 4 store success score #.valid_slots blue.misc run data modify storage blue:trims inventory[].components."minecraft:trim".material set from storage blue:trims inventory[-1].components."minecraft:trim".material
execute if score #.valid_slots blue.misc matches 0 store success score #.valid_slots blue.misc run return 1
attribute @s water_movement_efficiency modifier remove blue:tr.set
attribute @s movement_efficiency modifier remove blue:tr.set
attribute @s sneaking_speed modifier remove blue:tr.set
attribute @s knockback_resistance modifier remove blue:tr.set
attribute @s armor_toughness modifier remove blue:tr.set
attribute @s movement_speed modifier remove blue:tr.set
attribute @s attack_damage modifier remove blue:tr.set
attribute @s attack_speed modifier remove blue:tr.set
attribute @s max_health modifier remove blue:tr.set
attribute @s armor modifier remove blue:tr.set
attribute @s luck modifier remove blue:tr.set
tag @s[tag=blue.tr.mats.amethyst] remove blue.tr.mats.amethyst
tag @s[tag=blue.tr.mats.gold] remove blue.tr.mats.gold
tag @s remove blue.tr.mats.set