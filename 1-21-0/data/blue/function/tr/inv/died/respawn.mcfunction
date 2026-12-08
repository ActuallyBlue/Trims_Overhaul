scoreboard players set @s blue.tr.combat 500
scoreboard players operation #.link blue.id = @s blue.id
execute if data storage blue:trims stored_items[0] run function blue:tr/inv/item/return/start
advancement grant @s[advancements={blue:tr/display/guides/inventory=false}] only blue:tr/display/guides/inventory
scoreboard players remove #.tr.respawning blue.misc 1
tag @s remove blue.tr.respawn
function blue:tr/inv/died/gamerule
execute if score #.temp blue.misc matches 1 run function blue:tr/inv/force_update