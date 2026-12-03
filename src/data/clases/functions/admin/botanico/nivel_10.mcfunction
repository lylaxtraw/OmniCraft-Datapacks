tag @s add clases_sync
tag @s add sub_botanico
tag @s add cl_tecnico
puffish_skills category unlock @s clases:cl_tecnico
puffish_skills skills unlock @s clases:cl_tecnico hub
puffish_skills points add @s clases:cl_tecnico 444
puffish_skills skills unlock @s clases:cl_tecnico botanico_1
puffish_skills skills unlock @s clases:cl_tecnico botanico_2
puffish_skills skills unlock @s clases:cl_tecnico botanico_3
puffish_skills skills unlock @s clases:cl_tecnico botanico_4
puffish_skills skills unlock @s clases:cl_tecnico botanico_5
puffish_skills skills unlock @s clases:cl_tecnico botanico_6
puffish_skills skills unlock @s clases:cl_tecnico botanico_7
puffish_skills skills unlock @s clases:cl_tecnico botanico_8
puffish_skills skills unlock @s clases:cl_tecnico botanico_9
puffish_skills skills unlock @s clases:cl_tecnico botanico_10
tag @s remove clases_sync
scoreboard players set @s sub_botanico_tecnico 10
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Botánico nivel 10", "color": "aqua"}
