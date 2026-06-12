scoreboard players remove @s blue.tr.primary_data 1
attribute @s generic.armor modifier add b163102f-0-5-0-1 "blue:tr.trim" -0.15 multiply
execute if score @s blue.tr.primary_data matches 1.. run return 0
attribute @s generic.armor modifier remove b163102f-0-5-0-1