tag @s add clases_sync
tag @s add sub_logistico
tag @s add cl_tecnico
puffish_skills category unlock @s clases:cl_tecnico
puffish_skills skills unlock @s clases:cl_tecnico hub
puffish_skills points add @s clases:cl_tecnico 444
puffish_skills skills unlock @s clases:cl_tecnico logistico_1
puffish_skills skills unlock @s clases:cl_tecnico logistico_2
puffish_skills skills unlock @s clases:cl_tecnico logistico_3
puffish_skills skills unlock @s clases:cl_tecnico logistico_4
puffish_skills skills unlock @s clases:cl_tecnico logistico_5
puffish_skills skills unlock @s clases:cl_tecnico logistico_6
puffish_skills skills unlock @s clases:cl_tecnico logistico_7
puffish_skills skills unlock @s clases:cl_tecnico logistico_8
puffish_skills skills unlock @s clases:cl_tecnico logistico_9
puffish_skills skills unlock @s clases:cl_tecnico logistico_10
tag @s remove clases_sync
scoreboard players set @s sub_logistico_tecnico 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Logístico nivel 10", "color": "aqua"}
