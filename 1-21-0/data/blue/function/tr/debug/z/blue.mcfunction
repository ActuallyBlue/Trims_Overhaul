execute unless items entity @s weapon.* stick run kill b163102f-0-9-0-1
execute if items entity @s weapon.* stick run tag @e[tag=,distance=..48] add b.no_tags
execute if items entity @s weapon.* stick positioned ^ ^0.1 ^4 run tp b163102f-0-9-0-1 ~ ~-0.4 ~ facing entity @s eyes
execute if items entity @s weapon.* stick positioned ^ ^0.1 ^4 run summon text_display ~ ~-0.4 ~ {UUID:[I;-1318907857,9,0,1],view_range:0.5,teleport_duration:2,Tags:["blue.debug.display"],brightness:{block:15,sky:15},text:'"err"',alignment:center}
execute if items entity @s weapon.* stick if predicate blue:shared/is_sneaking positioned ^ ^ ^24 run data modify storage blue:trims temp.debug_mode set from entity @n[tag=!blue.debug.display] Tags
execute if items entity @s weapon.* stick unless predicate blue:shared/is_sneaking positioned ^ ^ ^6 run data modify storage blue:trims temp.debug_mode set from entity @n[tag=!blue.debug.display] Tags
execute unless items entity @s weapon.* warped_fungus_on_a_stick[custom_data~{blue:{tr:{debug:1b}}}] run return run scoreboard players reset @s blue.tr.debug.fungus
execute store result score #.debug_temp blue.misc run data get entity @s SelectedItemSlot
execute if score #.debug_temp blue.misc matches 0 run title @s actionbar "Vortex"
execute if score #.debug_temp blue.misc matches 1 run title @s actionbar "Reversal"
execute if score #.debug_temp blue.misc matches 2 run title @s actionbar "Warp"
execute if score #.debug_temp blue.misc matches 3 run title @s actionbar "Disfigure"
execute if score #.debug_temp blue.misc matches 4 run title @s actionbar "Greataxe / Halt"
execute if score #.debug_temp blue.misc matches 5 run title @s actionbar "Ballista"
execute if score #.debug_temp blue.misc matches 6 run title @s actionbar "Tidal Surge"
execute if score #.debug_temp blue.misc matches 7 run title @s actionbar "Exchange"
execute if score #.debug_temp blue.misc matches 8 run title @s actionbar "Kinetic Barrier"
execute unless score @s blue.tr.debug.fungus matches 1.. run return fail
scoreboard players reset @s blue.tr.debug.fungus
tag @s add blue.tr.current_tick
tag @s add blue.tr.trusted_player
scoreboard players reset @s blue.tr.primary_cooldown
scoreboard players operation #.link blue.id = @s blue.id
execute if score #.debug_temp blue.misc matches 0..4 run function blue:tr/debug/z/blue_cast
execute if score #.debug_temp blue.misc matches 5 run scoreboard players set @s blue.tr.third_data 225
execute if score #.debug_temp blue.misc matches 5 run scoreboard players set @s blue.tr.primary_data 480
execute if score #.debug_temp blue.misc matches 5 at @s run function blue:tr/effects/sentry/ballista/shoot
execute if score #.debug_temp blue.misc matches 5 at @s run tp @s ~ ~ ~ ~ ~9
execute if score #.debug_temp blue.misc matches 6 positioned over motion_blocking positioned ~ ~20 ~ run function blue:tr/effects/tide/aquatic/burst/tidal_surge
execute if score #.debug_temp blue.misc matches 7 run scoreboard players set @s blue.tr.primary_data 105
execute if score #.debug_temp blue.misc matches 7 at @s run function blue:tr/effects/host/exchange/channel
execute if score #.debug_temp blue.misc matches 7 run effect clear @e[distance=..16] invisibility
execute if score #.debug_temp blue.misc matches 8 run scoreboard players set @s blue.tr.damage_blocked 3000
execute if score #.debug_temp blue.misc matches 8 at @s anchored eyes run function blue:tr/effects/ward/kinetic/release
tag @s remove blue.tr.trusted_player
tag @s remove blue.tr.current_tick