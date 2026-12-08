execute if score @s blue.tr.current_trim matches 13..18 run function blue:tr/inv/unequip/3rd
execute if score @s blue.tr.current_trim matches 7..12 run function blue:tr/inv/unequip/2nd
execute if score @s blue.tr.current_trim matches 1..6 run function blue:tr/inv/unequip/1st
execute if score @s blue.tr.current_trim matches 1.. run return 0
function blue:tr/inv/unequip/3rd
function blue:tr/inv/unequip/2nd
function blue:tr/inv/unequip/1st