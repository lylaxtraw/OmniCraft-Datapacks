attribute @s puffish_attributes:natural_regeneration modifier remove 7864c62b-7b57-5cd7-86ca-975de3f6f4b6
execute store success score @s tmp run attribute @s puffish_attributes:natural_regeneration modifier add 7864c62b-7b57-5cd7-86ca-975de3f6f4b6 "clases_area_bardo_1" 0.05 multiply_base
execute if score @s tmp matches 1 run scoreboard players set @s aa_bardo_1 1
