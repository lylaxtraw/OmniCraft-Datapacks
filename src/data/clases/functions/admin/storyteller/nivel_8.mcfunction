tag @s add clases_sync
tag @s add sub_storyteller
tag @s add cl_roleador
puffish_skills category unlock @s clases:cl_roleador
puffish_skills skills unlock @s clases:cl_roleador hub
puffish_skills points add @s clases:cl_roleador 136
puffish_skills skills unlock @s clases:cl_roleador storyteller_1
puffish_skills skills unlock @s clases:cl_roleador storyteller_2
puffish_skills skills unlock @s clases:cl_roleador storyteller_3
puffish_skills skills unlock @s clases:cl_roleador storyteller_4
puffish_skills skills unlock @s clases:cl_roleador storyteller_5
puffish_skills skills unlock @s clases:cl_roleador storyteller_6
puffish_skills skills unlock @s clases:cl_roleador storyteller_7
puffish_skills skills unlock @s clases:cl_roleador storyteller_8
tag @s remove clases_sync
scoreboard players set @s sub_storyteller_roleador 8
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] Storyteller nivel 8", "color": "aqua"}
