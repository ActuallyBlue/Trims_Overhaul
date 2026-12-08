execute unless score @s blue.tr.current_trim matches 1.. run return fail
tellraw @s[advancements={blue:tr/tags={tutorial_trophy=false}}] {"translate":"blue.tr.trophy.first","fallback":" - Good job, you've obtained your first trim trophy! -\n These are difficult collectables that'll return through deaths and manual drops, but can still be lost, so store them well.","color":"gray"}
advancement grant @s only blue:tr/tags tutorial_trophy
playsound entity.villager.celebrate player @a[distance=..20] ~ ~ ~ 1 1
particle totem_of_undying ~ ~1 ~ 0.3 0.4 0.3 0.2 32
tag @s[tag=blue.tr.dune_trophy.sandstorm] remove blue.tr.dune_trophy.sandstorm
tag @s[tag=blue.tr.dune_trophy.geyser] remove blue.tr.dune_trophy.geyser
tag @s[tag=blue.tr.dune_trophy.hit] remove blue.tr.dune_trophy.hit
advancement grant @s[scores={blue.tr.current_trim=1}] only blue:tr/tags coast_trophy
advancement grant @s[scores={blue.tr.current_trim=2}] only blue:tr/tags dune_trophy
advancement grant @s[scores={blue.tr.current_trim=3}] only blue:tr/tags eye_trophy
advancement grant @s[scores={blue.tr.current_trim=4}] only blue:tr/tags host_trophy
advancement grant @s[scores={blue.tr.current_trim=5}] only blue:tr/tags raiser_trophy
advancement grant @s[scores={blue.tr.current_trim=6}] only blue:tr/tags rib_trophy
advancement grant @s[scores={blue.tr.current_trim=7}] only blue:tr/tags sentry_trophy
advancement grant @s[scores={blue.tr.current_trim=8}] only blue:tr/tags shaper_trophy
advancement grant @s[scores={blue.tr.current_trim=9}] only blue:tr/tags silence_trophy
advancement grant @s[scores={blue.tr.current_trim=10}] only blue:tr/tags snout_trophy
advancement grant @s[scores={blue.tr.current_trim=11}] only blue:tr/tags spire_trophy
advancement grant @s[scores={blue.tr.current_trim=12}] only blue:tr/tags tide_trophy
advancement grant @s[scores={blue.tr.current_trim=13}] only blue:tr/tags vex_trophy
advancement grant @s[scores={blue.tr.current_trim=14}] only blue:tr/tags ward_trophy
advancement grant @s[scores={blue.tr.current_trim=15}] only blue:tr/tags wayfinder_trophy
advancement grant @s[scores={blue.tr.current_trim=16}] only blue:tr/tags wild_trophy
advancement grant @s[scores={blue.tr.current_trim=17}] only blue:tr/tags bolt_trophy
advancement grant @s[scores={blue.tr.current_trim=18}] only blue:tr/tags flow_trophy
execute if score @s blue.tr.current_trim matches 1 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.coast
execute if score @s blue.tr.current_trim matches 1 store result storage blue:trims logs.trophy_counter.coast int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 2 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.dune
execute if score @s blue.tr.current_trim matches 2 store result storage blue:trims logs.trophy_counter.dune int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 3 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.eye
execute if score @s blue.tr.current_trim matches 3 store result storage blue:trims logs.trophy_counter.eye int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 4 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.host
execute if score @s blue.tr.current_trim matches 4 store result storage blue:trims logs.trophy_counter.host int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 5 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.raiser
execute if score @s blue.tr.current_trim matches 5 store result storage blue:trims logs.trophy_counter.raiser int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 6 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.rib
execute if score @s blue.tr.current_trim matches 6 store result storage blue:trims logs.trophy_counter.rib int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 7 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.sentry
execute if score @s blue.tr.current_trim matches 7 store result storage blue:trims logs.trophy_counter.sentry int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 8 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.shaper
execute if score @s blue.tr.current_trim matches 8 store result storage blue:trims logs.trophy_counter.shaper int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 9 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.silence
execute if score @s blue.tr.current_trim matches 9 store result storage blue:trims logs.trophy_counter.silence int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 10 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.snout
execute if score @s blue.tr.current_trim matches 10 store result storage blue:trims logs.trophy_counter.snout int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 11 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.spire
execute if score @s blue.tr.current_trim matches 11 store result storage blue:trims logs.trophy_counter.spire int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 12 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.tide
execute if score @s blue.tr.current_trim matches 12 store result storage blue:trims logs.trophy_counter.tide int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 13 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.vex
execute if score @s blue.tr.current_trim matches 13 store result storage blue:trims logs.trophy_counter.vex int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 14 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.ward
execute if score @s blue.tr.current_trim matches 14 store result storage blue:trims logs.trophy_counter.ward int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 15 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.wayfinder
execute if score @s blue.tr.current_trim matches 15 store result storage blue:trims logs.trophy_counter.wayfinder int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 16 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.wild
execute if score @s blue.tr.current_trim matches 16 store result storage blue:trims logs.trophy_counter.wild int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 17 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.bolt
execute if score @s blue.tr.current_trim matches 17 store result storage blue:trims logs.trophy_counter.bolt int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute if score @s blue.tr.current_trim matches 18 store result score #.trophy_temp blue.misc run data get storage blue:trims logs.trophy_counter.flow
execute if score @s blue.tr.current_trim matches 18 store result storage blue:trims logs.trophy_counter.flow int 1 run scoreboard players add #.trophy_temp blue.misc 1
execute store result score #.trophy_temp blue.misc run loot give @s loot blue:tr/z/trophy
execute if score #.trophy_temp blue.misc matches 0 run loot spawn ~ ~100 ~ loot blue:tr/z/trophy
execute if score #.trophy_temp blue.misc matches 0 positioned ~ ~100 ~ as @n[tag=,type=item,distance=..4] run function blue:tr/inv/item/store
execute if score #.trophy_temp blue.misc matches 0 store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get @s blue.id
scoreboard players reset #.trophy_temp blue.misc
execute if score @s blue.tr.current_trim matches 1 run data modify storage blue:trims logs.append set value {trim:{"translate":"Coast","color":"#C1C888"}}
execute if score @s blue.tr.current_trim matches 2 run data modify storage blue:trims logs.append set value {trim:{"translate":"Dune","color":"#E7C547"}}
execute if score @s blue.tr.current_trim matches 3 run data modify storage blue:trims logs.append set value {trim:{"translate":"Eye","color":"#1F8A46"}}
execute if score @s blue.tr.current_trim matches 4 run data modify storage blue:trims logs.append set value {trim:{"translate":"Host","color":"#A34646"}}
execute if score @s blue.tr.current_trim matches 5 run data modify storage blue:trims logs.append set value {trim:{"translate":"Raiser","color":"#95B623"}}
execute if score @s blue.tr.current_trim matches 6 run data modify storage blue:trims logs.append set value {trim:{"translate":"Rib","color":"#E6484B"}}
execute if score @s blue.tr.current_trim matches 7 run data modify storage blue:trims logs.append set value {trim:{"translate":"Sentry","color":"#4B885B"}}
execute if score @s blue.tr.current_trim matches 8 run data modify storage blue:trims logs.append set value {trim:{"translate":"Shaper","color":"#8F8F8F"}}
execute if score @s blue.tr.current_trim matches 9 run data modify storage blue:trims logs.append set value {trim:{"translate":"Silence","color":"#3842Cf"}}
execute if score @s blue.tr.current_trim matches 10 run data modify storage blue:trims logs.append set value {trim:{"translate":"Snout","color":"#F2B01A"}}
execute if score @s blue.tr.current_trim matches 11 run data modify storage blue:trims logs.append set value {trim:{"translate":"Spire","color":"#BE20C7"}}
execute if score @s blue.tr.current_trim matches 12 run data modify storage blue:trims logs.append set value {trim:{"translate":"Tide","color":"#199ADD"}}
execute if score @s blue.tr.current_trim matches 13 run data modify storage blue:trims logs.append set value {trim:{"translate":"Vex","color":"#CFC6A5"}}
execute if score @s blue.tr.current_trim matches 14 run data modify storage blue:trims logs.append set value {trim:{"translate":"Ward","color":"#5C70AE"}}
execute if score @s blue.tr.current_trim matches 15 run data modify storage blue:trims logs.append set value {trim:{"translate":"Wayfinder","color":"#F1FFC8"}}
execute if score @s blue.tr.current_trim matches 16 run data modify storage blue:trims logs.append set value {trim:{"translate":"Wild","color":"#00D529"}}
execute if score @s blue.tr.current_trim matches 17 run data modify storage blue:trims logs.append set value {trim:{"translate":"Bolt","color":"#B65D1A"}}
execute if score @s blue.tr.current_trim matches 18 run data modify storage blue:trims logs.append set value {trim:{"translate":"Flow","color":"#85B2C5"}}
function blue:shared/get_name
data modify storage blue:trims logs.trophies append from storage blue:trims logs.append
function blue:tr/debug/console/trophy with storage blue:trims logs.append.trim