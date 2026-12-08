advancement revoke @s only blue:tr/quests/coast req
execute store success score #.temp blue.misc if score #.tr.coast_completed blue.config matches 0
execute if score #.tr.coast_completed blue.config matches 2 if entity @s[tag=blue.tr.coast] run scoreboard players set #.temp blue.misc 1
execute if score #.tr.coast_completed blue.config matches 3 if entity @s[tag=!blue.tr.coast] run scoreboard players set #.temp blue.misc 1
execute if score #.tr.coast_completed blue.config matches 1 run scoreboard players set #.temp blue.misc -1
execute unless score #.tr.objective_type blue.config matches 1 run scoreboard players set #.temp blue.misc -1
execute if entity @s[advancements={blue:tr/blacklist={coast=true}}] run scoreboard players set #.temp blue.misc -1
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_coast=false}}] run scoreboard players set #.temp blue.misc -1
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=true}}] run scoreboard players set #.temp blue.misc -1
clear @s coast_armor_trim_smithing_template[!custom_data~{blue:{tr:{template:1b}}}] 1
execute if score #.temp blue.misc matches 1 anchored eyes positioned ^ ^ ^0.5 run function blue:tr/quests/coast_cast
execute unless score #.temp blue.misc matches -1 run return 0
tellraw @s {"translate":"blue.tr.coast_quest_warn","fallback":" Sunken templates do not resurface for locked seekers","color":"#C1C888","italic":true}
playsound entity.villager.work_shepherd player @a[distance=..20] ~ ~ ~ 1 0.7
particle white_ash ~ ~1 ~ 0.3 0.4 0.3 0 16 force
give @s tube_coral_block 4
give @s heart_of_the_sea 4
give @s conduit