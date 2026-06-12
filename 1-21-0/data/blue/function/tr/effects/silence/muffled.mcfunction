schedule function blue:tr/effects/silence/muffle_loop 1t
stopsound @s hostile
stopsound @s player
stopsound @s block
execute unless score #.60 blue.misc matches 40 run return fail
stopsound @s master item.elytra.flying
playsound item.elytra.flying master @s ~ -1000 ~ 0 2 0.2