tag @s add clases_sync
tag @s add sub_pve
tag @s add cl_luchador
puffish_skills category unlock @s clases:cl_luchador
puffish_skills skills unlock @s clases:cl_luchador hub
puffish_skills points add @s clases:cl_luchador 246
puffish_skills skills unlock @s clases:cl_luchador pve_1
puffish_skills skills unlock @s clases:cl_luchador pve_2
puffish_skills skills unlock @s clases:cl_luchador pve_3
puffish_skills skills unlock @s clases:cl_luchador pve_4
puffish_skills skills unlock @s clases:cl_luchador pve_5
puffish_skills skills unlock @s clases:cl_luchador pve_6
puffish_skills skills unlock @s clases:cl_luchador pve_7
puffish_skills skills unlock @s clases:cl_luchador pve_8
puffish_skills skills unlock @s clases:cl_luchador pve_9
tag @s remove clases_sync
scoreboard players set @s sub_pve_luchador 9
function clases:general/recalcular_jugador
tellraw @s {"text": "[prueba] PvE nivel 9", "color": "aqua"}
