$item replace entity @s armor.head with diamond_helmet[trim={material:"minecraft:$(material)",pattern:"minecraft:$(trim)"}]
$item replace entity @s armor.chest with diamond_chestplate[trim={material:"minecraft:$(material)",pattern:"minecraft:$(trim)"}]
$item replace entity @s armor.legs with diamond_leggings[trim={material:"minecraft:$(material)",pattern:"minecraft:$(trim)"}]
$item replace entity @s armor.feet with diamond_boots[trim={material:"minecraft:$(material)",pattern:"minecraft:$(trim)"}]
execute if score #t Set_Trim matches 2 run give @s compass
execute if score #t Set_Trim matches 2 run give @s lodestone
execute if score #t Set_Trim matches 2 run give @s filled_map
execute if score #t Set_Trim matches 2 run give @s fishing_rod
execute if score #t Set_Trim matches 3 run give @s echo_shard 64
execute if score #t Set_Trim matches 4 run give @s diamond_pickaxe
execute if score #t Set_Trim matches 4 run give @s tnt 9
execute if score #t Set_Trim matches 5 unless items entity @s container.* crossbow unless items entity @s weapon.offhand crossbow run give @s crossbow[enchantments={quick_charge:3}]
execute if score #t Set_Trim matches 5 run give @s arrow 16
execute if score #t Set_Trim matches 5 run effect give @s hero_of_the_village 240 4 true
execute if score #t Set_Trim matches 6 run give @s experience_bottle 16
execute if score #t Set_Trim matches 7 run give @s trident[enchantments={loyalty:3}]
execute if score #t Set_Trim matches 7 run give @s cod 34
execute if score #t Set_Trim matches 7 run give @s pufferfish 28
execute if score #t Set_Trim matches 7 run give @s salmon 22
execute if score #t Set_Trim matches 7 run give @s tropical_fish 16
execute if score #t Set_Trim matches 8 run give @s gold_nugget 32
execute if score #t Set_Trim matches 8 run give @s gold_ingot 26
execute if score #t Set_Trim matches 8 run give @s gold_block 20
execute if score #t Set_Trim matches 9 run give @s dragon_breath 8
execute if score #t Set_Trim matches 10 run give @s sand 64
execute if score #t Set_Trim matches 11 unless items entity @s container.* shield unless items entity @s weapon.offhand shield run give @s shield[custom_data={t:i,k:i}]
execute if score #t Set_Trim matches 12 run give @s iron_golem_spawn_egg
execute if score #t Set_Trim matches 14 run give @s trident[enchantments={loyalty:3}]
execute if score #t Set_Trim matches 14 run give @s trident[enchantments={riptide:3}]
execute if score #t Set_Trim matches 16 unless items entity @s container.* ender_pearl run give @s ender_pearl 4
execute if score #t Set_Trim matches 16 run give @s ender_eye
execute if score #t Set_Trim matches 16 run give @s spyglass
execute if score #t Set_Trim matches 17 unless items entity @s container.* #axes run give @s diamond_axe
execute if score #t Set_Trim matches 18 run give @s cornflower 16