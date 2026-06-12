execute store result score #.link blue.id run data get storage blue:trims temp.trust_list[0]
execute unless score @s blue.id = #.link blue.id run data modify storage blue:trims temp.trust_list_new append from storage blue:trims temp.trust_list[0]
data remove storage blue:trims temp.trust_list[0]
execute if data storage blue:trims temp.trust_list[0] run function blue:tr/delayed/cmd/trust/modify_iterate