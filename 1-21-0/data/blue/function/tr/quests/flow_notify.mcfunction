execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_flow=false}}] run return run advancement revoke @s only blue:tr/quests/flow_kills
tellraw @s {"translate":"blue.tr.flow_quest_info","fallback":" Last of the seven strikes, as one ever stronger begins","color":"#85B2C5","italic":true}
particle dust_pillar{block_state:{Name:iron_block,id:iron_block}} ~ ~ ~ 0.6 0 0.6 0.5 32 force
playsound item.mace.smash_ground player @a[distance=..20] ~ ~ ~ 2 0.6