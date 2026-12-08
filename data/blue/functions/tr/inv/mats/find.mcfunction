execute if predicate blue:tr/all_dura run function blue:tr/inv/mats/dura/any_low
execute if data storage blue:trims armor{feet:{material:"minecraft:quartz"},legs:{material:"minecraft:quartz"},chest:{material:"minecraft:quartz"},head:{material:"minecraft:quartz"}} run return 0
execute if data storage blue:trims armor{feet:{material:"minecraft:redstone"},legs:{material:"minecraft:redstone"},chest:{material:"minecraft:redstone"},head:{material:"minecraft:redstone"}} run return 0
execute if data storage blue:trims armor{feet:{material:"minecraft:netherite"},legs:{material:"minecraft:netherite"},chest:{material:"minecraft:netherite"},head:{material:"minecraft:netherite"}} run return 0
execute if data storage blue:trims armor{feet:{material:"minecraft:lapis"},legs:{material:"minecraft:lapis"},chest:{material:"minecraft:lapis"},head:{material:"minecraft:lapis"}} run return 0
execute if data storage blue:trims armor{feet:{material:"minecraft:iron"},legs:{material:"minecraft:iron"},chest:{material:"minecraft:iron"},head:{material:"minecraft:iron"}} run return 0
execute if data storage blue:trims armor{feet:{material:"minecraft:diamond"},legs:{material:"minecraft:diamond"},chest:{material:"minecraft:diamond"},head:{material:"minecraft:diamond"}} run return 0
execute if data storage blue:trims armor{feet:{material:"minecraft:copper"},legs:{material:"minecraft:copper"},chest:{material:"minecraft:copper"},head:{material:"minecraft:copper"}} run return 0
execute if data storage blue:trims armor{feet:{material:"minecraft:gold"},legs:{material:"minecraft:gold"},chest:{material:"minecraft:gold"},head:{material:"minecraft:gold"}} run return 0
execute if data storage blue:trims armor{feet:{material:"minecraft:emerald"},legs:{material:"minecraft:emerald"},chest:{material:"minecraft:emerald"},head:{material:"minecraft:emerald"}} run return 0
execute if data storage blue:trims armor{feet:{material:"minecraft:amethyst"},legs:{material:"minecraft:amethyst"},chest:{material:"minecraft:amethyst"},head:{material:"minecraft:amethyst"}} run return 0
attribute @s generic.knockback_resistance modifier remove b163102f-0-4-0-1
attribute @s generic.armor_toughness modifier remove b163102f-0-4-0-1
attribute @s generic.movement_speed modifier remove b163102f-0-4-0-1
attribute @s generic.attack_damage modifier remove b163102f-0-4-0-1
attribute @s generic.attack_speed modifier remove b163102f-0-4-0-1
attribute @s generic.max_health modifier remove b163102f-0-4-0-1
attribute @s generic.armor modifier remove b163102f-0-4-0-1
attribute @s generic.luck modifier remove b163102f-0-4-0-1
tag @s[tag=blue.tr.mats.amethyst] remove blue.tr.mats.amethyst
tag @s[tag=blue.tr.mats.gold] remove blue.tr.mats.gold
tag @s remove blue.tr.mats.set