function clases:admin/faccion/actualizar
execute if score @s action_ok matches 1 if score @s fac_id matches 0 run tellraw @s {"text":"Vinculacion quitada; se conserva el equipo de clase.","color":"green"}
execute if score @s action_ok matches 1 if score @s fac_id matches 1..16 run tellraw @s {"text":"Vinculacion aplicada. Asegurate de que el ID corresponda a tu party de OPAC.","color":"green"}
execute unless score @s action_ok matches 1 run tellraw @s {"text":"Vinculacion denegada: elige una clase y asigna un ID de faccion entre 0 y 16.","color":"red"}
