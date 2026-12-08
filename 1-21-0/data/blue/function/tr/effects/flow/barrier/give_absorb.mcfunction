execute facing entity @s eyes run particle cloud ~ ~ ~ ^ ^ ^10000000 0.00000003 0
execute if score #.temp blue.misc matches 1 if score @s blue.tr.secondary_cooldown matches 1.. run return run scoreboard players add @s[scores={blue.tr.primary_data=1..}] blue.tr.primary_data 9
give @s wind_charge
scoreboard players operation @s blue.tr.secondary_cooldown = #.tr.wind_absorption_cooldown blue.config
execute unless score #.tr.allow_breeze_afk blue.config matches 1 positioned as @s if predicate {type:any_of,condition:any_of,terms:[{type:entity_properties,condition:entity_properties,entity:this,predicate:{movement:{speed:{max:0.1}}}},{type:location_check,condition:location_check,predicate:{fluid:{fluids:"#water"}}},{type:location_check,condition:location_check,offsetY:-1,predicate:{fluid:{fluids:"#water"}}}]} run scoreboard players add @s blue.tr.secondary_cooldown 140
execute unless score @s blue.tr.primary_data matches 1.. run return fail
scoreboard players add @s blue.tr.trophy_data 1
scoreboard players add @s blue.tr.primary_data 10
execute if entity @s[scores={blue.tr.trophy_data=16..},advancements={blue:tr/tags={flow_trophy=false}}] run function blue:tr/effects/give_trophy