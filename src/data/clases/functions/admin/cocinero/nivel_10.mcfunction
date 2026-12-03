tag @s add clases_sync
tag @s add sub_cocinero
tag @s add cl_tecnico
puffish_skills category unlock @s clases:cl_tecnico
puffish_skills skills unlock @s clases:cl_tecnico hub
puffish_skills points add @s clases:cl_tecnico 444
puffish_skills skills unlock @s clases:cl_tecnico cocinero_1
puffish_skills skills unlock @s clases:cl_tecnico cocinero_2
puffish_skills skills unlock @s clases:cl_tecnico cocinero_3
puffish_skills skills unlock @s clases:cl_tecnico cocinero_4
puffish_skills skills unlock @s clases:cl_tecnico cocinero_5
puffish_skills skills unlock @s clases:cl_tecnico cocinero_6
puffish_skills skills unlock @s clases:cl_tecnico cocinero_7
puffish_skills skills unlock @s clases:cl_tecnico cocinero_8
puffish_skills skills unlock @s clases:cl_tecnico cocinero_9
puffish_skills skills unlock @s clases:cl_tecnico cocinero_10
tag @s remove clases_sync
scoreboard players set @s sub_cocinero_tecnico 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Cocinero nivel 10", "color": "aqua"}
