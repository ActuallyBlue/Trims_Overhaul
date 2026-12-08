tag @s remove blue.tr.modify
data remove storage blue:trims temp.stored_items[-1].player_id
data modify entity @s Item set from storage blue:trims temp.stored_items[-1]
execute if items entity @s contents #blue:tr/templates[!custom_data~{blue:{tr:{template:1b}}}] run item modify entity @s contents blue:tr/template_data