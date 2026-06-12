function blue:tr/inv/unequip/scores
function blue:tr/inv/unequip/attributes
tag @s remove blue.tr.trim.spire
execute if predicate blue:tr/aperture_res run effect clear @s resistance
tag @s remove blue.tr.spire.origin