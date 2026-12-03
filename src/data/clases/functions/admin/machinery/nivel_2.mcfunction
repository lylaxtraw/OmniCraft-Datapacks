tag @s add clases_sync
tag @s add sub_machinery
tag @s add cl_tecnico
puffish_skills category unlock @s clases:cl_tecnico
puffish_skills skills unlock @s clases:cl_tecnico hub
puffish_skills points add @s clases:cl_tecnico 3
puffish_skills skills unlock @s clases:cl_tecnico machinery_1
puffish_skills skills unlock @s clases:cl_tecnico machinery_2
tag @s remove clases_sync
scoreboard players set @s sub_machinery_tecnico 2
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Machinery nivel 2", "color": "aqua"}
