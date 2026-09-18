execute unless score #.tr.no_wither_message blue.config matches 1 run tellraw @s [{"text":"- ","color":"dark_gray"},{"translate":"blue.tr.killed_wither","fallback":"Killing a Wither has unlocked trim synergies (material pairs)","color":"gray","italic":true}]
execute unless entity b163102f-0-0-0-100000000 run function blue:shared/load
item replace entity b163102f-0-0-0-100000000 armor.head from entity @s armor.head
item replace entity @s armor.head with air
advancement grant @s only blue:tr/inv_checks
item replace entity @s armor.head from entity b163102f-0-0-0-100000000 armor.head
advancement grant @s only blue:tr/inv_checks