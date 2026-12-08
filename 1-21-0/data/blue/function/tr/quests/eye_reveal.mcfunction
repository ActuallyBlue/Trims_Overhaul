execute at @e[tag=blue.tr.quest.eye,type=area_effect_cloud] run particle glow ~ ~10 ~ 0.5 10 0.5 0 1 force
execute at @e[tag=blue.tr.quest.eye,type=area_effect_cloud] run particle glow ~ ~0.5 ~ 1.5 0.5 1.5 1 12 force
execute if entity @e[tag=blue.tr.quest.eye,limit=1,type=area_effect_cloud] run schedule function blue:tr/quests/eye_reveal 1t