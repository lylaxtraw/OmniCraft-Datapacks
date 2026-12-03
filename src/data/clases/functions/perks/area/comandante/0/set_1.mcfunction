attribute @s minecraft:generic.movement_speed modifier remove f1ece974-1798-5721-b17c-d9ae3896175d
execute store success score @s tmp run attribute @s minecraft:generic.movement_speed modifier add f1ece974-1798-5721-b17c-d9ae3896175d "clases_area_comandante_0" 0.05 multiply_base
execute if score @s tmp matches 1 run scoreboard players set @s aa_comandante_0 1
