attribute @s puffish_attributes:stamina modifier remove d5a3ece4-e6a5-535e-a323-7ba3c0b9a19d
execute store success score @s tmp run attribute @s puffish_attributes:stamina modifier add d5a3ece4-e6a5-535e-a323-7ba3c0b9a19d "clases_sprint_logistico_0" 0.05 multiply_base
execute if score @s tmp matches 1 run scoreboard players set @s as_logistico_0 1
