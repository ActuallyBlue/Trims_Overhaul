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
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 0 run scoreboard objectives add blue.tr.damage_blocked custom:damage_blocked_by_shield
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 0 run return 0
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 1 run tellraw @a [{"text":"trims.toggle_test_world","color":"gray"},{"text":": ","color":"dark_gray"},{"translate":"addServer.resourcePack.disabled","fallback":"%s","with":[{"translate":"manageServer.resourcePack.disabled","fallback":"Disabled"}],"color":"dark_red"}]
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 1 run scoreboard objectives remove Set_Trim
execute unless score #t Set_Trim matches 1.. if entity @s if score enabled Set_Trim matches 1 run return 0
execute unless score #t Set_Trim matches 1.. unless entity @s run scoreboard players enable @a Set_Trim
execute unless score #t Set_Trim matches 1.. unless entity @s run schedule function blue:tr/debug/z/toggle_test_world 1t
execute unless score #t Set_Trim matches 1.. unless entity @s as @a[scores={Set_Trim=1..}] at @s run function blue:tr/debug/z/toggle_test_world
execute unless score #t Set_Trim matches 1.. unless entity @s run return 0
execute unless entity @s[advancements={blue:tr/tags={tutorial_barrage=true,tutorial_piercer=true,tutorial_vortex=true,tutorial_pickup_trim=true,tutorial_new_player=true,tutorial_creative=true,tutorial_transfer=true}}] run function blue:tr/delayed/cmd/toggle_tutorials
scoreboard players reset @s Set_Trim
scoreboard players enable @s Set_Trim
execute if score #t Set_Trim matches ..1 run tellraw @s [{"translate":"Wayfinder","color":"#F1FFC8","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 2"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Silence","color":"#3842Cf","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 3"}},"\n",{"translate":"Shaper","color":"#8F8F8F","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 4"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Sentry","color":"#4B885B","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 5"}},"\n",{"translate":"Raiser","color":"#95B623","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 6"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Coast","color":"#C1C888","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 7"}},"\n",{"translate":"Snout","color":"#F2B01A","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 8"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Spire","color":"#BE20C7","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 9"}},"\n",{"translate":"Dune","color":"#E7C547","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 10"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Ward","color":"#5C70AE","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 11"}},"\n",{"translate":"Host","color":"#A34646","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 12"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Tide","color":"#199ADD","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 14"}},"\n",{"translate":"Eye","color":"#1F8A46","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 16"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Vex","color":"#CFC6A5","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 17"}},"\n",{"translate":"Wild","color":"#00D529","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 18"}},{"text":"  |  ","color":"dark_gray"},{"translate":"Rib","color":"#E6484B","clickEvent":{"action":"run_command","value":"/trigger Set_Trim set 19"}}]
execute if score #t Set_Trim matches ..1 run return 0
clear
give @s skeleton_spawn_egg
give @s zombie_spawn_egg
advancement grant @s only blue:tr/inv_checks
function blue:tr/inv/unequip/attributes
function blue:tr/inv/unequip/scores
execute if score #t Set_Trim matches 2 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:wayfinder",material:"minecraft:netherite"}}
execute if score #t Set_Trim matches 2 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:wayfinder",material:"minecraft:netherite"}}
execute if score #t Set_Trim matches 2 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:wayfinder",material:"minecraft:netherite"}}
execute if score #t Set_Trim matches 2 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:wayfinder",material:"minecraft:netherite"}}
execute if score #t Set_Trim matches 2 run give @s compass
execute if score #t Set_Trim matches 2 run give @s lodestone
execute if score #t Set_Trim matches 2 run give @s filled_map
execute if score #t Set_Trim matches 2 run give @s fishing_rod
execute if score #t Set_Trim matches 3 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:silence",material:"minecraft:diamond"}}
execute if score #t Set_Trim matches 3 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:silence",material:"minecraft:diamond"}}
execute if score #t Set_Trim matches 3 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:silence",material:"minecraft:diamond"}}
execute if score #t Set_Trim matches 3 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:silence",material:"minecraft:diamond"}}
execute if score #t Set_Trim matches 3 run give @s echo_shard 64
execute if score #t Set_Trim matches 4 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:shaper",material:"minecraft:copper"}}
execute if score #t Set_Trim matches 4 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:shaper",material:"minecraft:copper"}}
execute if score #t Set_Trim matches 4 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:shaper",material:"minecraft:copper"}}
execute if score #t Set_Trim matches 4 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:shaper",material:"minecraft:copper"}}
execute if score #t Set_Trim matches 4 run give @s diamond_pickaxe
execute if score #t Set_Trim matches 4 run give @s tnt 32
execute if score #t Set_Trim matches 5 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:sentry",material:"minecraft:diamond"}}
execute if score #t Set_Trim matches 5 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:sentry",material:"minecraft:diamond"}}
execute if score #t Set_Trim matches 5 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:sentry",material:"minecraft:diamond"}}
execute if score #t Set_Trim matches 5 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:sentry",material:"minecraft:diamond"}}
execute if score #t Set_Trim matches 5 run give @s crossbow{Enchantments:[{lvl:3s,id:quick_charge}]}
execute if score #t Set_Trim matches 5 run give @s arrow 16
execute if score #t Set_Trim matches 6 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:raiser",material:"minecraft:lapis"}}
execute if score #t Set_Trim matches 6 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:raiser",material:"minecraft:lapis"}}
execute if score #t Set_Trim matches 6 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:raiser",material:"minecraft:lapis"}}
execute if score #t Set_Trim matches 6 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:raiser",material:"minecraft:lapis"}}
execute if score #t Set_Trim matches 6 run give @s experience_bottle
execute if score #t Set_Trim matches 6 run xp set @s 60 levels
execute if score #t Set_Trim matches 7 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:coast",material:"minecraft:emerald"}}
execute if score #t Set_Trim matches 7 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:coast",material:"minecraft:emerald"}}
execute if score #t Set_Trim matches 7 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:coast",material:"minecraft:emerald"}}
execute if score #t Set_Trim matches 7 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:coast",material:"minecraft:emerald"}}
execute if score #t Set_Trim matches 7 run give @s trident{Enchantments:[{lvl:3s,id:loyalty}]}
execute if score #t Set_Trim matches 7 run give @s cod 32
execute if score #t Set_Trim matches 7 run give @s pufferfish 32
execute if score #t Set_Trim matches 7 run give @s salmon 32
execute if score #t Set_Trim matches 7 run give @s tropical_fish 32
execute if score #t Set_Trim matches 8 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:snout",material:"minecraft:gold"}}
execute if score #t Set_Trim matches 8 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:snout",material:"minecraft:gold"}}
execute if score #t Set_Trim matches 8 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:snout",material:"minecraft:gold"}}
execute if score #t Set_Trim matches 8 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:snout",material:"minecraft:gold"}}
execute if score #t Set_Trim matches 8 run give @s gold_nugget 32
execute if score #t Set_Trim matches 8 run give @s gold_ingot 32
execute if score #t Set_Trim matches 8 run give @s gold_block 32
execute if score #t Set_Trim matches 9 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:spire",material:"minecraft:amethyst"}}
execute if score #t Set_Trim matches 9 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:spire",material:"minecraft:amethyst"}}
execute if score #t Set_Trim matches 9 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:spire",material:"minecraft:amethyst"}}
execute if score #t Set_Trim matches 9 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:spire",material:"minecraft:amethyst"}}
execute if score #t Set_Trim matches 9 run give @s dragon_breath 16
execute if score #t Set_Trim matches 10 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:dune",material:"minecraft:iron"}}
execute if score #t Set_Trim matches 10 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:dune",material:"minecraft:iron"}}
execute if score #t Set_Trim matches 10 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:dune",material:"minecraft:iron"}}
execute if score #t Set_Trim matches 10 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:dune",material:"minecraft:iron"}}
execute if score #t Set_Trim matches 10 run give @s sand 32
execute if score #t Set_Trim matches 11 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:ward",material:"minecraft:netherite"}}
execute if score #t Set_Trim matches 11 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:ward",material:"minecraft:netherite"}}
execute if score #t Set_Trim matches 11 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:ward",material:"minecraft:netherite"}}
execute if score #t Set_Trim matches 11 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:ward",material:"minecraft:netherite"}}
execute if score #t Set_Trim matches 11 run give @s shield
execute if score #t Set_Trim matches 12 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:host",material:"minecraft:redstone"}}
execute if score #t Set_Trim matches 12 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:host",material:"minecraft:redstone"}}
execute if score #t Set_Trim matches 12 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:host",material:"minecraft:redstone"}}
execute if score #t Set_Trim matches 12 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:host",material:"minecraft:redstone"}}
execute if score #t Set_Trim matches 12 run give @s iron_golem_spawn_egg
execute if score #t Set_Trim matches 14 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:tide",material:"minecraft:lapis"}}
execute if score #t Set_Trim matches 14 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:tide",material:"minecraft:lapis"}}
execute if score #t Set_Trim matches 14 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:tide",material:"minecraft:lapis"}}
execute if score #t Set_Trim matches 14 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:tide",material:"minecraft:lapis"}}
execute if score #t Set_Trim matches 14 run give @s trident{Enchantments:[{lvl:3s,id:riptide}]}
execute if score #t Set_Trim matches 14 run give @s trident{Enchantments:[{lvl:3s,id:loyalty}]}
execute if score #t Set_Trim matches 16 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:eye",material:"minecraft:gold"}}
execute if score #t Set_Trim matches 16 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:eye",material:"minecraft:gold"}}
execute if score #t Set_Trim matches 16 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:eye",material:"minecraft:gold"}}
execute if score #t Set_Trim matches 16 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:eye",material:"minecraft:gold"}}
execute if score #t Set_Trim matches 16 run give @s ender_pearl 8
execute if score #t Set_Trim matches 16 run give @s ender_eye 4
execute if score #t Set_Trim matches 16 run give @s spyglass
execute if score #t Set_Trim matches 17 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:vex",material:"minecraft:quartz"}}
execute if score #t Set_Trim matches 17 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:vex",material:"minecraft:quartz"}}
execute if score #t Set_Trim matches 17 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:vex",material:"minecraft:quartz"}}
execute if score #t Set_Trim matches 17 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:vex",material:"minecraft:quartz"}}
execute if score #t Set_Trim matches 17 run give @s diamond_axe
execute if score #t Set_Trim matches 18 run give @s cornflower 16
execute if score #t Set_Trim matches 18 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:wild",material:"minecraft:emerald"}}
execute if score #t Set_Trim matches 18 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:wild",material:"minecraft:emerald"}}
execute if score #t Set_Trim matches 18 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:wild",material:"minecraft:emerald"}}
execute if score #t Set_Trim matches 18 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:wild",material:"minecraft:emerald"}}
execute if score #t Set_Trim matches 19 run scoreboard players set @s blue.tr.combat -2400
execute if score #t Set_Trim matches 19 run item replace entity @s armor.head with diamond_helmet{Trim:{pattern:"minecraft:rib",material:"minecraft:redstone"}}
execute if score #t Set_Trim matches 19 run item replace entity @s armor.chest with diamond_chestplate{Trim:{pattern:"minecraft:rib",material:"minecraft:redstone"}}
execute if score #t Set_Trim matches 19 run item replace entity @s armor.legs with diamond_leggings{Trim:{pattern:"minecraft:rib",material:"minecraft:redstone"}}
execute if score #t Set_Trim matches 19 run item replace entity @s armor.feet with diamond_boots{Trim:{pattern:"minecraft:rib",material:"minecraft:redstone"}}