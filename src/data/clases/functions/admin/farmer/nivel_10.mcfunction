tag @s add clases_sync
tag @s add sub_farmer
tag @s add cl_tecnico
puffish_skills category unlock @s clases:cl_tecnico
puffish_skills skills unlock @s clases:cl_tecnico hub
puffish_skills points add @s clases:cl_tecnico 444
puffish_skills skills unlock @s clases:cl_tecnico farmer_1
puffish_skills skills unlock @s clases:cl_tecnico farmer_2
puffish_skills skills unlock @s clases:cl_tecnico farmer_3
puffish_skills skills unlock @s clases:cl_tecnico farmer_4
puffish_skills skills unlock @s clases:cl_tecnico farmer_5
puffish_skills skills unlock @s clases:cl_tecnico farmer_6
puffish_skills skills unlock @s clases:cl_tecnico farmer_7
puffish_skills skills unlock @s clases:cl_tecnico farmer_8
puffish_skills skills unlock @s clases:cl_tecnico farmer_9
puffish_skills skills unlock @s clases:cl_tecnico farmer_10
tag @s remove clases_sync
scoreboard players set @s sub_farmer_tecnico 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Farmer nivel 10", "color": "aqua"}
