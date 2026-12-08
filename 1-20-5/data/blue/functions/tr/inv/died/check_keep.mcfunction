tag @s add blue.tr.checked
execute unless items entity @s contents *[trim] unless items entity @s contents #blue:tr/templates unless items entity @s contents *[custom_data~{blue:{tr:{trophy:{valid:1b}}}}] run return fail
execute if score #.tr.death_untrim blue.config matches 1 if items entity @s contents *[trim] if score #.tr.ownership_system blue.config matches 1 run return run function blue:tr/inv/untrim/item
execute if score #.player blue.tr.died matches 1.. if items entity @s contents #blue:tr/templates unless score #.drop_temp blue.misc >= #.tr.death_transfer_amount blue.config run return run function blue:tr/inv/died/swap
execute if entity @s[tag=blue.tr.extra] run return fail
data modify storage blue:trims stored_items append from entity @s Item
execute store result storage blue:trims stored_items[-1].player_id int 1 run scoreboard players get #.death_link blue.id
kill