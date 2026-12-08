execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_tide=false}}] run advancement revoke @s only blue:tr/quests/tide
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_tide=false}}] run return 0
tellraw @s {"translate":"blue.tr.tide_quest_info","fallback":" The sea's rarest slain as its Elders begin to cower","color":"#199ADD","italic":true}
playsound entity.elder_guardian.hurt player @a[distance=..20] ~ ~ ~ 1 0.7
execute anchored eyes run particle nautilus ^ ^ ^3 1 1 1 5 32 force