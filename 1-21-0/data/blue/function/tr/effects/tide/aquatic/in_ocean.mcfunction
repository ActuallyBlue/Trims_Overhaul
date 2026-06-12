execute unless score #.swimming blue.misc matches 1 run particle dolphin ~ ~0.9 ~ 0.22 0.4 0.22 0 1
execute if predicate {"condition":"location_check","predicate":{"structures":"monument"}} run return run scoreboard players remove #.tide.recharge blue.misc 45
scoreboard players remove #.tide.recharge blue.misc 15