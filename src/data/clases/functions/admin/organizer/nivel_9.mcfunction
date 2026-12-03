tag @s add clases_sync
tag @s add sub_organizer
tag @s add cl_tecnico
puffish_skills category unlock @s clases:cl_tecnico
puffish_skills skills unlock @s clases:cl_tecnico hub
puffish_skills points add @s clases:cl_tecnico 246
puffish_skills skills unlock @s clases:cl_tecnico organizer_1
puffish_skills skills unlock @s clases:cl_tecnico organizer_2
puffish_skills skills unlock @s clases:cl_tecnico organizer_3
puffish_skills skills unlock @s clases:cl_tecnico organizer_4
puffish_skills skills unlock @s clases:cl_tecnico organizer_5
puffish_skills skills unlock @s clases:cl_tecnico organizer_6
puffish_skills skills unlock @s clases:cl_tecnico organizer_7
puffish_skills skills unlock @s clases:cl_tecnico organizer_8
puffish_skills skills unlock @s clases:cl_tecnico organizer_9
tag @s remove clases_sync
scoreboard players set @s sub_organizer_tecnico 9
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Organizer nivel 9", "color": "aqua"}
