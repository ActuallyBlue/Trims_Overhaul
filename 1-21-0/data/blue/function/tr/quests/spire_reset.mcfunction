advancement revoke @s only blue:tr/quests/spire_crystals
advancement revoke @s only blue:tr/quests/spire_reset
execute if score #.tr.require_unlock blue.config matches 1 if entity @s[advancements={blue:tr/tags={unlocked_spire=false}}] run return fail
tellraw @s {"translate":"blue.tr.spire_quest_reset","fallback":" Landing on pale stone eases your body as crystals renew","color":"#BE20C7","italic":true}
playsound block.amethyst_cluster.break player @a[distance=...20] ~ ~ ~ 1 0.6
particle witch ~ ~1 ~ 0.3 0.4 0.3 1 16 force