execute in the_nether run forceload add 200600 200600
execute in the_nether run setblock 200600 2 200600 barrel{}
execute in overworld run forceload add 200600 200600
execute in overworld run fill 200601 0 200599 200599 3 200601 bedrock
execute in overworld run setblock 200600 2 200600 barrel{}
execute in the_end run forceload add 200600 200600
execute in the_end run setblock 200600 2 200600 barrel{}
schedule function blue:shared/repeat 1s
scoreboard objectives add blue.rejoin custom:leave_game
scoreboard objectives add blue.particles dummy
scoreboard objectives add blue.config dummy
scoreboard objectives add blue.misc dummy
scoreboard objectives add blue.id dummy