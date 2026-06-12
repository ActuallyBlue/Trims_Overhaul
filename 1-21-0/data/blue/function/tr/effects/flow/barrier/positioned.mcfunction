execute summon breeze_wind_charge run data modify entity @s {} merge from storage blue:trims merge.boost
execute if entity @s[advancements={blue:tr/ability/flow_gust=false}] run return fail
execute if score @s blue.tr.primary_data matches 1.. run return fail
advancement revoke @s only blue:tr/ability/flow_gust
execute if score #.flow.gust_strength blue.config matches ..0 run return fail
scoreboard players operation #.temp blue.misc = #.flow.gust_strength blue.config
execute if score #.temp blue.misc matches 3.. if entity @s[x_rotation=70..90] run scoreboard players remove #.flow.gust_strength blue.config 3
execute store result storage blue:trims temp.int int 1 run scoreboard players get #.flow.gust_strength blue.config
execute unless predicate blue:shared/can_see_sky store result storage blue:trims temp.int int 0.8 run scoreboard players get #.flow.gust_strength blue.config
execute if score #.temp blue.misc matches 3.. if entity @s[x_rotation=70..90] run scoreboard players add #.flow.gust_strength blue.config 3
execute summon armor_stand run loot replace entity @s armor.head loot {pools:[{rolls:1,entries:[{type:item,name:warped_button,functions:[{function:set_enchantments,enchantments:{"blue:tr/gust":{type:storage,storage:"blue:trims",path:"temp.int"}}}]}]}]}
execute summon wind_charge run data modify entity @s {} merge from storage blue:trims merge.boost