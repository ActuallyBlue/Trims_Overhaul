execute if items entity @s armor.* *[damage~{durability:{max:10}},trim] run function blue:tr/inv/mats/dura/any_low
execute if data storage blue:trims armor{feet:{material:"minecraft:quartz"},legs:{material:"minecraft:quartz"},chest:{material:"minecraft:quartz"},head:{material:"minecraft:quartz"}} run return fail
execute if data storage blue:trims armor{feet:{material:"minecraft:redstone"},legs:{material:"minecraft:redstone"},chest:{material:"minecraft:redstone"},head:{material:"minecraft:redstone"}} run return fail
execute if data storage blue:trims armor{feet:{material:"minecraft:netherite"},legs:{material:"minecraft:netherite"},chest:{material:"minecraft:netherite"},head:{material:"minecraft:netherite"}} run return fail
execute if data storage blue:trims armor{feet:{material:"minecraft:lapis"},legs:{material:"minecraft:lapis"},chest:{material:"minecraft:lapis"},head:{material:"minecraft:lapis"}} run return fail
execute if data storage blue:trims armor{feet:{material:"minecraft:iron"},legs:{material:"minecraft:iron"},chest:{material:"minecraft:iron"},head:{material:"minecraft:iron"}} run return fail
execute if data storage blue:trims armor{feet:{material:"minecraft:diamond"},legs:{material:"minecraft:diamond"},chest:{material:"minecraft:diamond"},head:{material:"minecraft:diamond"}} run return fail
execute if data storage blue:trims armor{feet:{material:"minecraft:copper"},legs:{material:"minecraft:copper"},chest:{material:"minecraft:copper"},head:{material:"minecraft:copper"}} run return fail
execute if data storage blue:trims armor{feet:{material:"minecraft:gold"},legs:{material:"minecraft:gold"},chest:{material:"minecraft:gold"},head:{material:"minecraft:gold"}} run return fail
execute if data storage blue:trims armor{feet:{material:"minecraft:emerald"},legs:{material:"minecraft:emerald"},chest:{material:"minecraft:emerald"},head:{material:"minecraft:emerald"}} run return fail
execute if data storage blue:trims armor{feet:{material:"minecraft:amethyst"},legs:{material:"minecraft:amethyst"},chest:{material:"minecraft:amethyst"},head:{material:"minecraft:amethyst"}} run return fail
execute if data storage blue:trims armor{feet:{material:"minecraft:resin"},legs:{material:"minecraft:resin"},chest:{material:"minecraft:resin"},head:{material:"minecraft:resin"}} run return fail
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