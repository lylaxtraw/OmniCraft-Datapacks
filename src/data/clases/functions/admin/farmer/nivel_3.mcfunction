tag @s add clases_sync
tag @s add sub_farmer
tag @s add cl_tecnico
puffish_skills category unlock @s clases:cl_tecnico
puffish_skills skills unlock @s clases:cl_tecnico hub
puffish_skills points add @s clases:cl_tecnico 6
puffish_skills skills unlock @s clases:cl_tecnico farmer_1
puffish_skills skills unlock @s clases:cl_tecnico farmer_2
puffish_skills skills unlock @s clases:cl_tecnico farmer_3
tag @s remove clases_sync
scoreboard players set @s sub_farmer_tecnico 3
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Farmer nivel 3", "color": "aqua"}
