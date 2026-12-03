tag @s add clases_sync
tag @s add sub_machinery
tag @s add cl_tecnico
puffish_skills category unlock @s clases:cl_tecnico
puffish_skills skills unlock @s clases:cl_tecnico hub
puffish_skills points add @s clases:cl_tecnico 444
puffish_skills skills unlock @s clases:cl_tecnico machinery_1
puffish_skills skills unlock @s clases:cl_tecnico machinery_2
puffish_skills skills unlock @s clases:cl_tecnico machinery_3
puffish_skills skills unlock @s clases:cl_tecnico machinery_4
puffish_skills skills unlock @s clases:cl_tecnico machinery_5
puffish_skills skills unlock @s clases:cl_tecnico machinery_6
puffish_skills skills unlock @s clases:cl_tecnico machinery_7
puffish_skills skills unlock @s clases:cl_tecnico machinery_8
puffish_skills skills unlock @s clases:cl_tecnico machinery_9
puffish_skills skills unlock @s clases:cl_tecnico machinery_10
tag @s remove clases_sync
scoreboard players set @s sub_machinery_tecnico 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Machinery nivel 10", "color": "aqua"}
