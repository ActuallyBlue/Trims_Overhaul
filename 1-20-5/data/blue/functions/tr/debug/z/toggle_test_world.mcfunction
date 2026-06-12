scoreboard objectives add Set_Trim trigger
scoreboard players reset #t Set_Trim
scoreboard players operation #t Set_Trim = @s Set_Trim
execute unless score #t Set_Trim matches 1.. if entity @s store success score enabled Set_Trim run schedule clear blue:tr/debug/z/toggle_test_world
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 0 run tellraw @a [{"text":"trims.toggle_test_world","color":"gray"},{"text":": ","color":"dark_gray"},{"translate":"addServer.resourcePack.enabled","fallback":"%s","with":[{"translate":"manageServer.resourcePack.enabled","fallback":"Enabled"}],"color":"dark_green"}]
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 0 run tellraw @a [{"text":"\n'/trigger Set_Trim'","color":"white","clickEvent":{"action":"run_command","value":"/trigger Set_Trim"}},{"translate":"blue.tr.test_world_guide","fallback":" to change trims and give yourself items","color":"gray"}]
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 0 run tellraw @s {"translate":"blue.tr.test_world_warn","fallback":"Also ask yourself: \"Is this world important?\" before using this. If the answer is yes, run this function again.\n"}
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 0 run team add blue.tr.silence
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 0 run team add blue.tr.rib
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 0 run scoreboard objectives add blue.tr.mined_sand mined:sand
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 0 run scoreboard objectives add blue.tr.fear dummy
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 0 run scoreboard objectives add blue.tr.used_pearl used:ender_pearl
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 0 run schedule function blue:tr/debug/z/toggle_test_world 1t
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 0 run scoreboard objectives add blue.tr.salmon_cooldown dummy
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 0 run return run scoreboard objectives add blue.tr.damage_blocked custom:damage_blocked_by_shield
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 1 run tellraw @a [{"text":"trims.toggle_test_world","color":"gray"},{"text":": ","color":"dark_gray"},{"translate":"addServer.resourcePack.disabled","fallback":"%s","with":[{"translate":"manageServer.resourcePack.disabled","fallback":"Disabled"}],"color":"dark_red"}]
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 1 run return run scoreboard objectives remove Set_Trim
execute unless score #t Set_Trim matches 1.. unless entity @s run scoreboard players enable @a Set_Trim
execute unless score #t Set_Trim matches 1.. unless entity @s run schedule function blue:tr/debug/z/toggle_test_world 1t
execute unless score #t Set_Trim matches 1.. unless entity @s run return run execute as @a[scores={Set_Trim=1..}] at @s run function blue:tr/debug/z/toggle_test_world
execute unless entity @s[advancements={blue:tr/tags={tutorial_barrage=true,tutorial_piercer=true,tutorial_vortex=true,tutorial_pickup_trim=true,tutorial_new_player=true,tutorial_creative=true,tutorial_transfer=true}}] run function blue:tr/delayed/cmd/toggle_tutorials
scoreboard players reset @s Set_Trim
scoreboard players enable @s Set_Trim
execute if score #t Set_Trim matches ..1 run return run tellraw @s [{"translate":"Wayfinder","color":"#F1FFC8","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 2"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Silence","color":"#3842Cf","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 3"}},"\n",{"translate":"Shaper","color":"#8F8F8F","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 4"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Sentry","color":"#4B885B","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 5"}},"\n",{"translate":"Raiser","color":"#95B623","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 6"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Coast","color":"#C1C888","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 7"}},"\n",{"translate":"Snout","color":"#F2B01A","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 8"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Spire","color":"#BE20C7","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 9"}},"\n",{"translate":"Dune","color":"#E7C547","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 10"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Ward","color":"#5C70AE","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 11"}},"\n",{"translate":"Host","color":"#A34646","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 12"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Tide","color":"#199ADD","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 14"}},"\n",{"translate":"Eye","color":"#1F8A46","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 16"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Vex","color":"#CFC6A5","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 17"}},"\n",{"translate":"Wild","color":"#00D529","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 18"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Rib","color":"#E6484B","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 19"}}]
clear
give @s skeleton_spawn_egg
give @s zombie_spawn_egg
advancement grant @s only blue:tr/inv_checks
function blue:tr/inv/unequip/attributes
function blue:tr/inv/unequip/scores
scoreboard players reset @s blue.tr.combat
execute if score #t Set_Trim matches 2 run function blue:tr/debug/z/set_trim {translate:Wayfinder,material:netherite,trim:wayfinder}
execute if score #t Set_Trim matches 3 run function blue:tr/debug/z/set_trim {translate:Silence,material:diamond,trim:silence}
execute if score #t Set_Trim matches 4 run function blue:tr/debug/z/set_trim {translate:Shaper,material:copper,trim:shaper}
execute if score #t Set_Trim matches 5 run function blue:tr/debug/z/set_trim {translate:Sentry,material:diamond,trim:sentry}
execute if score #t Set_Trim matches 6 run function blue:tr/debug/z/set_trim {translate:Raiser,material:lapis,trim:raiser}
execute if score #t Set_Trim matches 7 run function blue:tr/debug/z/set_trim {translate:Coast,material:emerald,trim:coast}
execute if score #t Set_Trim matches 8 run function blue:tr/debug/z/set_trim {translate:Snout,material:gold,trim:snout}
execute if score #t Set_Trim matches 9 run function blue:tr/debug/z/set_trim {translate:Spire,material:amethyst,trim:spire}
execute if score #t Set_Trim matches 10 run function blue:tr/debug/z/set_trim {translate:Dune,material:iron,trim:dune}
execute if score #t Set_Trim matches 11 run function blue:tr/debug/z/set_trim {translate:Ward,material:netherite,trim:ward}
execute if score #t Set_Trim matches 12 run function blue:tr/debug/z/set_trim {translate:Host,material:redstone,trim:host}
execute if score #t Set_Trim matches 14 run function blue:tr/debug/z/set_trim {translate:Tide,material:lapis,trim:tide}
execute if score #t Set_Trim matches 16 run function blue:tr/debug/z/set_trim {translate:Eye,material:gold,trim:eye}
execute if score #t Set_Trim matches 17 run function blue:tr/debug/z/set_trim {translate:Vex,material:quartz,trim:vex}
execute if score #t Set_Trim matches 18 run function blue:tr/debug/z/set_trim {translate:Wild,material:emerald,trim:wild}
execute if score #t Set_Trim matches 19 run function blue:tr/debug/z/set_trim {translate:Rib,material:redstone,trim:rib}