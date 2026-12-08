execute if entity @s[advancements={blue:tr/tags={raiser_trophy=false}}] run function blue:tr/effects/give_trophy
advancement revoke @s only blue:tr/ability/piercer_kill req
xp add @s 50