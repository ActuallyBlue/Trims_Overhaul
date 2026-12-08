scoreboard players set #.limit_success blue.misc 0
playsound ui.button.click player @s 0 -128 0 0 0.75 0.75
$data modify storage blue:trims log_display set value $(check)
$function blue:tr/debug/logs/$(type)
data remove storage blue:trims log_display
execute if score #.limit_success blue.misc matches 0 run tellraw @a [{"text":"- ","color":"dark_gray"},{"translate":"blue.tr.logs.empty","fallback":"Nothing has been stored in this type of log yet","color":"gray"}]
scoreboard players reset #.limit_success blue.misc