execute if score @s prank_inm matches 1 run tellraw @s {"text":"Tu inmunidad ya está activa.","color":"yellow"}
execute unless score @s prank_inm matches 1 unless score @s prank_vale matches 1.. run tellraw @s {"text":"No tienes vales de inmunidad. Se otorga 1 al bajar de P5 a un nivel menor.","color":"red"}
execute unless score @s prank_inm matches 1 if score @s prank_vale matches 1.. run function clases:pranks/inmunidad_ok
