execute as @e[tag=blue.tr.respawn,limit=1,type=player] run function blue:tr/inv/died/respawn
execute if score #.tr.respawning blue.misc matches 1.. run schedule function blue:tr/inv/died/loop 10t