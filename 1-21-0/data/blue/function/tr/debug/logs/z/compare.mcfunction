data modify storage blue:trims logs.compare_temp set from storage blue:trims logs.temp[0]
execute store success score #.temp1 blue.misc run data modify storage blue:trims logs.compare_temp merge from storage blue:trims log_display
execute if score #.temp1 blue.misc matches 1 run data modify storage blue:trims logs.temp[0].skip_display set value 1b
execute if score #.temp1 blue.misc matches 0 run scoreboard players set #.limit_success blue.misc 1