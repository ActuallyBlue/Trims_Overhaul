execute if data storage blue:trims item.Item.tag.Trim if score #.tr.death_untrim blue.config matches 1 if score #.tr.ownership_system blue.config matches 1 run function blue:tr/inv/untrim/item
execute if data storage blue:trims item.Item.tag.Trim if score #.tr.death_untrim blue.config matches 1 if score #.tr.ownership_system blue.config matches 1 run return 0
scoreboard players reset #.template_temp blue.misc
execute if score #.player blue.tr.died matches 1.. unless data storage blue:trims item.Item.tag.blue.tr.trophy{valid:1b} unless score #.drop_temp blue.misc >= #.tr.death_transfer_amount blue.config run function blue:tr/inv/died/swap
execute if score #.template_temp blue.misc matches 1 run return 0
execute if entity @s[tag=blue.tr.extra] run return 0
data modify storage blue:trims stored_items append from entity @s Item
execute store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get #.death_link blue.id
kill