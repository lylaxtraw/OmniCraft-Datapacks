attribute @s puffish_attributes:stamina modifier remove e6a3e4e7-bb40-569e-a421-c49c27705b10
execute store success score @s tmp run attribute @s puffish_attributes:stamina modifier add e6a3e4e7-bb40-569e-a421-c49c27705b10 "clases_area_bardo_0" 0.05 multiply_base
execute if score @s tmp matches 1 run scoreboard players set @s aa_bardo_0 1
