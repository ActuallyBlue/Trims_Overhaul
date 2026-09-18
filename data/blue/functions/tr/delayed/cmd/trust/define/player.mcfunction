scoreboard players operation #.pre_link blue.id = #.link blue.id
execute store result score #.link blue.id run data get storage blue:trims temp.id
data remove storage blue:trims temp.trust_list
data modify storage blue:trims temp.trust_list set from entity @e[tag=blue.tr.trust_list,predicate=blue:shared/id_link,type=marker,limit=1] data.trust_list
scoreboard players operation #.link blue.id = #.pre_link blue.id
function blue:tr/delayed/cmd/trust/define/player_iterate