advancement revoke @s only blue:tr/ability/withering req
playsound entity.wither_skeleton.death player @a[distance=..20] ^ ^ ^4 1 1.5
playsound entity.wither_skeleton.death player @a[distance=..20] ^ ^ ^4 1 1.5
execute anchored eyes run loot spawn ^ ^-0.25 ^2 kill @e[tag=!smithed.entity,type=wither_skeleton,limit=1]
execute if predicate blue:r/40c anchored eyes run loot spawn ^ ^-0.25 ^2 kill @e[tag=!smithed.entity,type=wither_skeleton,limit=1]
scoreboard players add @s[scores={blue.tr.secondary_data=1..1000}] blue.tr.secondary_data 50
advancement grant @s only blue:tr/tags can_inflict