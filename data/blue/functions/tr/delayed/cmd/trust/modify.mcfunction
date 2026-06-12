execute store result score #.link blue.id run data get storage blue:trims temp.id
execute unless entity @s[tag=blue.tr.trusted_player] unless entity @e[tag=blue.tr.trust_list,predicate=blue:shared/id_link,type=marker,limit=1] positioned 200600 0 200600 summon marker run function blue:tr/delayed/cmd/trust/spawn_entity
execute unless entity @s[tag=blue.tr.trusted_player] run data modify entity @e[tag=blue.tr.trust_list,predicate=blue:shared/id_link,type=marker,limit=1] data.trust_list append from storage blue:trims temp.target_id
execute unless entity @s[tag=blue.tr.trusted_player] run return 0
data merge storage blue:trims {temp:{trust_list:[],trust_list_new:[]}}
data modify storage blue:trims temp.trust_list set from entity @e[tag=blue.tr.trust_list,predicate=blue:shared/id_link,type=marker,limit=1] data.trust_list
function blue:tr/delayed/cmd/trust/modify_iterate
data modify entity @e[tag=blue.tr.trust_list,predicate=blue:shared/id_link,type=marker,limit=1] data.trust_list set from storage blue:trims temp.trust_list_new