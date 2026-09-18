advancement revoke @s only blue:tr/quests/wayfinder_display
execute if score #.tr.wayfinder_completed blue.config matches 1.. unless entity @s[tag=blue.tr.wayfinder] run return fail
execute if score #.tr.limit_owned_trims blue.config matches 1.. if entity @s[advancements={blue:tr/tags={trim_limit=true}}] run return fail
scoreboard players operation #.temp blue.misc = @s blue.tr.structures
scoreboard players set @s blue.tr.structures 0
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={ancient_city=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={bastion_remnant=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={buried_treasure=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={desert_pyramid=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={end_city=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={fortress=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={igloo=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={jungle_pyramid=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={mansion=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={mineshaft=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={monument=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={nether_fossil=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={ocean_ruin=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={pillager_outpost=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={ruined_portal=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={shipwreck=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={stronghold=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={swamp_hut=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={trail_ruins=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={village=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={trial_chamber=true}}] blue.tr.structures 1
scoreboard players add @s[advancements={blue:tr/quests/wayfinder={abandoned_camp=true}}] blue.tr.structures 1
execute unless score #.temp blue.misc < @s blue.tr.structures run return fail
playsound block.note_block.bell player @s[tag=!blue.tr.no_display] ~ ~ ~ 0.5 2
title @s[tag=!blue.tr.no_display] actionbar [{"translate":"blue.tr.wayfinder_quest_info","fallback":"New Structure!","color":"#F1FFC8"},{"text":" • ","color":"gray"},{"score":{"name":"@s","objective":"blue.tr.structures"}},"/17"]
execute if score @s blue.tr.structures matches 17 run function blue:tr/completion/wayfinder