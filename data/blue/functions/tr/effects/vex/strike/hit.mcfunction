execute positioned ^ ^ ^3 as @e[type=!#blue:shared/peaceful,sort=nearest,distance=..4] unless entity b163102f-0-8-0-1 at @s on attacker if score @s[advancements={blue:tr/ability/double_strike=true}] blue.tr.current_trim matches 13 run summon area_effect_cloud ~ ~ ~ {Rotation:[0,180],Radius:0,Duration:1,UUID:[I;-1318907857,8,0,1]}
scoreboard players add @s[advancements={blue:tr/ability/double_strike={fangs=false}}] blue.tr.third_data 1
execute if entity @s[advancements={blue:tr/ability/double_strike={fangs=false}}] unless entity @e[tag=blue.tr.vex.fang,type=evoker_fangs,distance=..16,limit=1] run function blue:tr/effects/vex/strike/fangs
advancement revoke @s only blue:tr/ability/double_strike
kill b163102f-0-8-0-1