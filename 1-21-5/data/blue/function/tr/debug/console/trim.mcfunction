execute store success storage blue:trims temp.console_log.forceloaded byte 1 run forceload add 0 0
clone 0 0 0 0 1 0 200600 0 200600 strict
setblock 0 0 0 test_block{message:"This was supposed to be a useful message",mode:"log"} strict
loot replace block 200600 2 200600 container.10 loot blue:tr/z/head
data modify storage blue:trims temp.console_log.name set from block 200600 2 200600 Items[{Slot:10b}].components.minecraft:profile.name
$data modify storage blue:trims temp.console_log.msg set value "completed $(translate)'s objective"
function blue:tr/debug/console/modify with storage blue:trims temp.console_log
setblock 0 1 0 redstone_block
clone 200600 0 200600 200600 1 200600 0 0 0 strict
execute if data storage blue:trims temp.console_log{forceloaded:1b} run forceload remove 0 0
data remove storage blue:trims temp.console_log