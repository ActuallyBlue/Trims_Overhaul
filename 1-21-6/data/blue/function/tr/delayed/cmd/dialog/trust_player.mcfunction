execute store result storage blue:trims temp.id int 1 run scoreboard players operation #.temp blue.misc = @s blue.id
execute store result storage blue:trims temp.int int 1 run scoreboard players add #.temp blue.misc 1000
function blue:tr/delayed/cmd/dialog/trust_button with storage blue:trims temp
loot replace block 200600 2 200600 container.10 loot blue:tr/z/head
data modify storage blue:trims dialog.screen.body[-1].item.components set from block 200600 2 200600 Items[{Slot:10b}].components