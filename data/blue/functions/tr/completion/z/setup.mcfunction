execute if score #.tr.objective_announcements blue.config matches 1 run playsound block.beacon.activate player @a[distance=16..] 0 -100 0 0 2 0.2
title @s actionbar {"translate":"blue.tr.quest_complete","fallback":"Quest Complete!","with":[{"storage":"blue:trims","nbt":"logs.append.trim","interpret":true,"extra":["'s"]}],"color":"gray"}
execute if entity @s[advancements={blue:tr/tags={prefer_auto_desc=true}}] run function blue:tr/delayed/cmd/trim_messages
scoreboard players set #.template_loot blue.misc 4
function blue:shared/get_name
function blue:tr/completion/z/list
advancement grant @s[advancements={blue:tr/tags={trim_limit=false}}] only blue:tr/tags trim_limit
advancement grant @s[advancements={blue:tr/display/guides/ownership=false}] only blue:tr/display/guides/ownership
tellraw @s[advancements={blue:tr/tags={prefer_auto_desc=false}}] {"translate":"blue.tr.description_prompt","fallback":"\n Click here while holding the trim or template you just obtained to read about its abilities! %s\n","color":"gray","hoverEvent":{"action":"show_text","contents":{"translate":"blue.tr.description_prompt.hover","fallback":"This same menu can be accessed through the main menu\n%s -> [Info] -> [Description]","with":[{"text":"/trigger Trims_Menu.BLUE"}],"color":"gray"}},"clickEvent":{"action":"run_command","value":"/trigger Trims_Menu.BLUE set 51"},"with":[[{"text":"[","clickEvent":{"action":"run_command","value":"/trigger Trims_Menu.BLUE set 101"},"hoverEvent":{"action":"show_text","contents":{"translate":"blue.tr.description_prompt.auto","fallback":"Automatically send a trim's full description upon completing its objective","color":"gray"}},"color":"white"},{"translate":"blue.tr.auto","fallback":"AUTO","color":"white"},{"text":"]"}]]}
execute unless score #.objective_temp blue.misc matches 2..3 run data modify storage blue:trims logs.append.cmd set value 1b
execute if score #.objective_temp blue.misc matches 3 run data modify storage blue:trims logs.append.rng set value 1b
data modify storage blue:trims logs.completions append from storage blue:trims logs.append
playsound block.beacon.activate player @s ~ ~ ~ 1 2
data remove storage blue:trims logs.append.cmd
data remove storage blue:trims logs.append.rng
schedule function blue:tr/completion/z/delay 2t
advancement grant @s only blue:tr/inv_checks
tag @s add blue.tr.rtd_cooldown
title @s title ""
execute if score #.tr.ownership_system blue.config matches 1 run function blue:tr/inv/force_update
schedule function blue:tr/completion/z/reset 1t