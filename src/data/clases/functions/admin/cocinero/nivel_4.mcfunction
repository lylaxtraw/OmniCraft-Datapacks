tag @s add clases_sync
tag @s add sub_cocinero
tag @s add cl_tecnico
puffish_skills category unlock @s clases:cl_tecnico
puffish_skills skills unlock @s clases:cl_tecnico hub
puffish_skills points add @s clases:cl_tecnico 12
puffish_skills skills unlock @s clases:cl_tecnico cocinero_1
puffish_skills skills unlock @s clases:cl_tecnico cocinero_2
puffish_skills skills unlock @s clases:cl_tecnico cocinero_3
puffish_skills skills unlock @s clases:cl_tecnico cocinero_4
tag @s remove clases_sync
scoreboard players set @s sub_cocinero_tecnico 4
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Cocinero nivel 4", "color": "aqua"}
