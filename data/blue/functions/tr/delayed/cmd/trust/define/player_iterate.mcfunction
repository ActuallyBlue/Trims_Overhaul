execute store result score #.trust blue.id run data get storage blue:trims temp.trust_list[0]
execute if score @s blue.id = #.trust blue.id run tag @s add blue.tr.trusted_player
data remove storage blue:trims temp.trust_list[0]
execute if data storage blue:trims temp.trust_list[0] run function blue:tr/delayed/cmd/trust/define/player_iterate