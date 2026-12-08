execute if entity @s[advancements={blue:tr/ability/vortex_kill={warden=true},blue:tr/tags={silence_trophy=false}}] run function blue:tr/effects/give_trophy
give @s[advancements={blue:tr/ability/vortex_kill={warden=true}}] echo_shard 16
advancement revoke @s only blue:tr/ability/vortex_kill
scoreboard players remove @s blue.tr.primary_cooldown 3
scoreboard players set @s[scores={blue.tr.primary_cooldown=..-1}] blue.tr.primary_cooldown 0