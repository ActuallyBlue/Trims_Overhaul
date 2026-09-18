execute if score #.wayfinder.grapple_halt blue.config matches 1 run tp @s @s
scoreboard players reset #.temp blue.misc
execute if entity @s[gamemode=survival] run scoreboard players set #.temp blue.misc -1
execute if entity @s[gamemode=adventure] run scoreboard players set #.temp blue.misc -2
gamemode creative
tp @s ~ ~1000 ~
execute positioned ^ ^ ^-1.6 positioned ~ ~1002 ~ summon end_crystal run damage @s 1
execute positioned ^ ^ ^-1.6 positioned ~ ~1002 ~ summon end_crystal run damage @s 1
tp @s ~ ~0.5 ~
execute if score #.temp blue.misc matches -1 run gamemode survival
execute if score #.temp blue.misc matches -2 run gamemode adventure
playsound entity.leash_knot.place player @s ~ ~ ~ 2 0.5
execute store result score @s blue.tr.schedule_context run schedule function blue:tr/effects/wayfinder/sound 2t append
scoreboard players set #.temp blue.misc -10000
execute if items entity @s weapon fishing_rod[enchantments~[{enchantments:unbreaking,levels:1}]] run scoreboard players set #.temp blue.misc -8000
execute if items entity @s weapon fishing_rod[enchantments~[{enchantments:unbreaking,levels:2}]] run scoreboard players set #.temp blue.misc -6000
execute if items entity @s weapon fishing_rod[enchantments~[{enchantments:unbreaking,levels:{min:3}}]] run scoreboard players set #.temp blue.misc -4000
execute if biome ~ ~ ~ #blue:shared/old_growth run scoreboard players operation #.temp blue.misc /= #2 blue.misc
item modify entity @s[gamemode=!creative] weapon blue:shared/damage
execute if items entity @s weapon fishing_rod[damage~{damage:{max:63}}] run return fail
particle item{item:"fishing_rod"} ^ ^1 ^0.5 0.1 0.1 0.1 0.1 8
playsound entity.item.break player @a[distance=..20] ~ ~ ~ 1 1
item replace entity @s weapon with air