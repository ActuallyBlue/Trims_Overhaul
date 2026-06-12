function blue:tr/inv/unequip/scores
function blue:tr/inv/unequip/attributes
tag @s remove blue.tr.trim.spire
execute if predicate {"condition":"entity_properties","entity":"this","predicate":{"effects":{"resistance":{"amplifier":78}}}} run effect clear @s resistance
tag @s remove blue.tr.spire.origin