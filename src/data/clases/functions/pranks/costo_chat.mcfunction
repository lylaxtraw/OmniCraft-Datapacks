execute if score @s prank_req_t matches 1 run function clases:pranks/costo_aumento
execute if score @s prank_req_t matches 2 if score @s prank_req_m matches 1.. run function clases:pranks/costo_degrado
execute if score @s prank_req_t matches 2 if score @s prank_req_m matches 0 run tellraw @s {"text":"Este degradado no tiene costo en minerales.","color":"green"}
