advancement revoke @s only blue:tr/quests/silence_down
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_silence=false}}] run return fail
tellraw @s {"translate":"blue.tr.silence_quest_reset","fallback":" Fleeing echos return below as their hunter is defeated","color":"#1643be","italic":true}
playsound entity.warden.tendril_clicks player @s ~ ~ ~ 0.5 0.75
particle sculk_soul ~ ~1 ~ 0.3 0.4 0.3 0 4 force