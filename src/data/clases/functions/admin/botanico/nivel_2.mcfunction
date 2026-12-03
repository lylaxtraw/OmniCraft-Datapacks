tag @s add clases_sync
tag @s add sub_botanico
tag @s add cl_tecnico
puffish_skills category unlock @s clases:cl_tecnico
puffish_skills skills unlock @s clases:cl_tecnico hub
puffish_skills points add @s clases:cl_tecnico 3
puffish_skills skills unlock @s clases:cl_tecnico botanico_1
puffish_skills skills unlock @s clases:cl_tecnico botanico_2
tag @s remove clases_sync
scoreboard players set @s sub_botanico_tecnico 2
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Botánico nivel 2", "color": "aqua"}
