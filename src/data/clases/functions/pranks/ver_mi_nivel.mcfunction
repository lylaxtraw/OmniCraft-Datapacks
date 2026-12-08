execute unless score @s prank_set matches 1 run tellraw @s {"text":"Aún no elegiste tu nivel de prank. Elige uno para continuar.","color":"yellow"}
execute unless score @s prank_set matches 1 run openguiscreen clases_pranks_niveles
execute if score @s prank_set matches 1 if score @s prank_lvl matches 0 run openguiscreen clases_pranks_mi_0
execute if score @s prank_set matches 1 if score @s prank_lvl matches 0 run function clases:pranks/desc_0
execute if score @s prank_set matches 1 if score @s prank_lvl matches 1 run openguiscreen clases_pranks_mi_1
execute if score @s prank_set matches 1 if score @s prank_lvl matches 1 run function clases:pranks/desc_1
execute if score @s prank_set matches 1 if score @s prank_lvl matches 2 run openguiscreen clases_pranks_mi_2
execute if score @s prank_set matches 1 if score @s prank_lvl matches 2 run function clases:pranks/desc_2
execute if score @s prank_set matches 1 if score @s prank_lvl matches 3 run openguiscreen clases_pranks_mi_3
execute if score @s prank_set matches 1 if score @s prank_lvl matches 3 run function clases:pranks/desc_3
execute if score @s prank_set matches 1 if score @s prank_lvl matches 4 run openguiscreen clases_pranks_mi_4
execute if score @s prank_set matches 1 if score @s prank_lvl matches 4 run function clases:pranks/desc_4
execute if score @s prank_set matches 1 if score @s prank_lvl matches 5 run openguiscreen clases_pranks_mi_5
execute if score @s prank_set matches 1 if score @s prank_lvl matches 5 run function clases:pranks/desc_5
execute if score @s prank_set matches 1 if score @s prank_lvl matches 6 run openguiscreen clases_pranks_mi_6
execute if score @s prank_set matches 1 if score @s prank_lvl matches 6 run function clases:pranks/desc_6
execute if score @s prank_set matches 1 run tellraw @s [{"text":"Vales de inmunidad: ","color":"gray"},{"score":{"name":"@s","objective":"prank_vale"}}]
