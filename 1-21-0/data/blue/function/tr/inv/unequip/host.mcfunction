function blue:tr/inv/unequip/scores
function blue:tr/inv/unequip/attributes
tag @s remove blue.tr.trim.host
tag @s remove blue.tr.host.channeling
scoreboard players operation #.death_link blue.id = @s blue.id
scoreboard players set @e[tag=blue.tr.host.guardian,predicate=blue:shared/death_link,type=iron_golem] blue.misc 200