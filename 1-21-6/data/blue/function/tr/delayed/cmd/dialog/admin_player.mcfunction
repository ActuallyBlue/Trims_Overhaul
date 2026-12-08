execute store result storage blue:trims temp.id int 1 run scoreboard players get @s blue.id
function blue:tr/delayed/cmd/dialog/player_row with storage blue:trims temp
execute store result storage blue:trims dialog.screen.body[-1].description.contents.hover_event.value.with[0] int 1 if items entity @s container.* #blue:tr/templates
execute store result storage blue:trims dialog.screen.body[-1].description.contents.hover_event.value.with[1] int 1 if items entity @s container.* *[trim]
execute store result storage blue:trims dialog.screen.body[-1].description.contents.hover_event.value.with[2] int 1 if items entity @s enderchest.* #blue:tr/templates
execute store result storage blue:trims dialog.screen.body[-1].description.contents.hover_event.value.with[3] int 1 if items entity @s enderchest.* *[trim]
execute if entity @s[tag=blue.tr.abilities_locked] run data modify storage blue:trims dialog.screen.body[-1].description.contents.hover_event.value.with[6] set value {"translate":"gui.yes","color":"dark_red"}
function blue:tr/delayed/cmd/dialog/trims/player_list
execute if data storage blue:trims dialog.screen.body[-1].description.contents.hover_event.value.with[7][1] run data remove storage blue:trims dialog.screen.body[-1].description.contents.hover_event.value.with[7][0]
loot replace block 200600 2 200600 container.10 loot blue:tr/z/head
data modify storage blue:trims dialog.screen.body[-1].item.components set from block 200600 2 200600 Items[{Slot:10b}].components