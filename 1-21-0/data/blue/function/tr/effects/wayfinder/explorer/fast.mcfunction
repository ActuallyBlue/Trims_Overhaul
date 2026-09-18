schedule function blue:tr/effects/wayfinder/explorer/loop 1t
execute if predicate {"condition":"entity_properties","type":"entity_properties","entity":"this","predicate":{"effects":{"minecraft:speed":{"amplifier":{"min":9}}}}} run particle wax_off ~ ~0.1 ~ 0.2 0.15 0.2 0 5
particle electric_spark ~ ~0.1 ~ 0.2 0.1 0.2 0 2
particle enchant ~ ~0.8 ~ 0.2 0.3 0.2 0.1 3