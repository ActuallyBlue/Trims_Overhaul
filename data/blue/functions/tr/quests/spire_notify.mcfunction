execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_spire=false}}] run advancement revoke @s only blue:tr/quests/spire_crystals
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_spire=false}}] run return 0
tellraw @s {"translate":"blue.tr.spire_quest_info","fallback":" All crystals destroyed, the Dragon Egg's secret revealed","color":"#BE20C7","italic":true}
playsound entity.ender_dragon.hurt player @a[distance=..20] ~ ~ ~ 1 0.5
particle dragon_breath ~ ~1 ~ 0.3 0.4 0.3 0.1 16 force