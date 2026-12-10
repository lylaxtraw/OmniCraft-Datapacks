scoreboard players set @s skilltree_next -1
execute if score @s cl_sel matches 1 if entity @s[tag=sub_minero] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 0
execute if score @s cl_sel matches 1 if entity @s[tag=sub_decorador] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 1
execute if score @s cl_sel matches 1 if entity @s[tag=sub_builder] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 2
execute if score @s cl_sel matches 1 if entity @s[tag=sub_paisajista] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 3
execute if score @s cl_sel matches 1 if entity @s[tag=sub_arquitecto_medieval] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 4
execute if score @s cl_sel matches 1 if entity @s[tag=sub_ingeniero_civil] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 5
execute if score @s cl_sel matches 1 if entity @s[tag=sub_aplanador] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 6
execute if score @s cl_sel matches 1 if entity @s[tag=sub_espeleologo] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 7
execute if score @s cl_sel matches 1 if entity @s[tag=sub_naviero] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 8
execute if score @s cl_sel matches 1 if entity @s[tag=sub_escultor] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 9
execute if score @s cl_sel matches 1 unless entity @s[tag=sub_minero] unless entity @s[tag=sub_decorador] unless entity @s[tag=sub_builder] unless entity @s[tag=sub_paisajista] unless entity @s[tag=sub_arquitecto_medieval] unless entity @s[tag=sub_ingeniero_civil] unless entity @s[tag=sub_aplanador] unless entity @s[tag=sub_espeleologo] unless entity @s[tag=sub_naviero] unless entity @s[tag=sub_escultor] run openguiscreen clases_skilltree_sub_constructor
execute if score @s cl_sel matches 2 if entity @s[tag=sub_pvp] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 10
execute if score @s cl_sel matches 2 if entity @s[tag=sub_pve] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 11
execute if score @s cl_sel matches 2 if entity @s[tag=sub_tanque] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 12
execute if score @s cl_sel matches 2 if entity @s[tag=sub_healer] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 13
execute if score @s cl_sel matches 2 if entity @s[tag=sub_arquero] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 14
execute if score @s cl_sel matches 2 if entity @s[tag=sub_mago_batalla] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 15
execute if score @s cl_sel matches 2 if entity @s[tag=sub_asesino] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 16
execute if score @s cl_sel matches 2 if entity @s[tag=sub_domador] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 17
execute if score @s cl_sel matches 2 if entity @s[tag=sub_cazador_jefes] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 18
execute if score @s cl_sel matches 2 if entity @s[tag=sub_comandante] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 19
execute if score @s cl_sel matches 2 if entity @s[tag=sub_herrero] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 20
execute if score @s cl_sel matches 2 unless entity @s[tag=sub_pvp] unless entity @s[tag=sub_pve] unless entity @s[tag=sub_tanque] unless entity @s[tag=sub_healer] unless entity @s[tag=sub_arquero] unless entity @s[tag=sub_mago_batalla] unless entity @s[tag=sub_asesino] unless entity @s[tag=sub_domador] unless entity @s[tag=sub_cazador_jefes] unless entity @s[tag=sub_comandante] unless entity @s[tag=sub_herrero] run openguiscreen clases_skilltree_sub_luchador
execute if score @s cl_sel matches 3 if entity @s[tag=sub_decorador] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 1
execute if score @s cl_sel matches 3 if entity @s[tag=sub_comandante] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 19
execute if score @s cl_sel matches 3 if entity @s[tag=sub_lore_builder] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 21
execute if score @s cl_sel matches 3 if entity @s[tag=sub_roleplayer] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 22
execute if score @s cl_sel matches 3 if entity @s[tag=sub_storyteller] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 23
execute if score @s cl_sel matches 3 if entity @s[tag=sub_bardo] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 24
execute if score @s cl_sel matches 3 if entity @s[tag=sub_cronista] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 25
execute if score @s cl_sel matches 3 if entity @s[tag=sub_mercader] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 26
execute if score @s cl_sel matches 3 if entity @s[tag=sub_lider_faccion] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 27
execute if score @s cl_sel matches 3 if entity @s[tag=sub_investigador] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 28
execute if score @s cl_sel matches 3 if entity @s[tag=sub_game_master] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 29
execute if score @s cl_sel matches 3 if entity @s[tag=sub_cartografo] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 30
execute if score @s cl_sel matches 3 unless entity @s[tag=sub_decorador] unless entity @s[tag=sub_comandante] unless entity @s[tag=sub_lore_builder] unless entity @s[tag=sub_roleplayer] unless entity @s[tag=sub_storyteller] unless entity @s[tag=sub_bardo] unless entity @s[tag=sub_cronista] unless entity @s[tag=sub_mercader] unless entity @s[tag=sub_lider_faccion] unless entity @s[tag=sub_investigador] unless entity @s[tag=sub_game_master] unless entity @s[tag=sub_cartografo] run openguiscreen clases_skilltree_sub_roleador
execute if score @s cl_sel matches 4 if entity @s[tag=sub_aplanador] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 6
execute if score @s cl_sel matches 4 if entity @s[tag=sub_herrero] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 20
execute if score @s cl_sel matches 4 if entity @s[tag=sub_mercader] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 26
execute if score @s cl_sel matches 4 if entity @s[tag=sub_farmer] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 31
execute if score @s cl_sel matches 4 if entity @s[tag=sub_machinery] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 32
execute if score @s cl_sel matches 4 if entity @s[tag=sub_organizer] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 33
execute if score @s cl_sel matches 4 if entity @s[tag=sub_cocinero] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 34
execute if score @s cl_sel matches 4 if entity @s[tag=sub_botanico] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 35
execute if score @s cl_sel matches 4 if entity @s[tag=sub_encantador] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 36
execute if score @s cl_sel matches 4 if entity @s[tag=sub_logistico] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 37
execute if score @s cl_sel matches 4 if entity @s[tag=sub_alquimista] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 38
execute if score @s cl_sel matches 4 unless entity @s[tag=sub_aplanador] unless entity @s[tag=sub_herrero] unless entity @s[tag=sub_mercader] unless entity @s[tag=sub_farmer] unless entity @s[tag=sub_machinery] unless entity @s[tag=sub_organizer] unless entity @s[tag=sub_cocinero] unless entity @s[tag=sub_botanico] unless entity @s[tag=sub_encantador] unless entity @s[tag=sub_logistico] unless entity @s[tag=sub_alquimista] run openguiscreen clases_skilltree_sub_tecnico
execute if score @s cl_sel matches 5 run openguiscreen clases_skilltree_casual
execute if score @s cl_sel matches 6 if entity @s[tag=sub_minero] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 0
execute if score @s cl_sel matches 6 if entity @s[tag=sub_decorador] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 1
execute if score @s cl_sel matches 6 if entity @s[tag=sub_builder] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 2
execute if score @s cl_sel matches 6 if entity @s[tag=sub_paisajista] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 3
execute if score @s cl_sel matches 6 if entity @s[tag=sub_arquitecto_medieval] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 4
execute if score @s cl_sel matches 6 if entity @s[tag=sub_ingeniero_civil] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 5
execute if score @s cl_sel matches 6 if entity @s[tag=sub_aplanador] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 6
execute if score @s cl_sel matches 6 if entity @s[tag=sub_espeleologo] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 7
execute if score @s cl_sel matches 6 if entity @s[tag=sub_naviero] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 8
execute if score @s cl_sel matches 6 if entity @s[tag=sub_escultor] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 9
execute if score @s cl_sel matches 6 if entity @s[tag=sub_pvp] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 10
execute if score @s cl_sel matches 6 if entity @s[tag=sub_pve] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 11
execute if score @s cl_sel matches 6 if entity @s[tag=sub_tanque] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 12
execute if score @s cl_sel matches 6 if entity @s[tag=sub_healer] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 13
execute if score @s cl_sel matches 6 if entity @s[tag=sub_arquero] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 14
execute if score @s cl_sel matches 6 if entity @s[tag=sub_mago_batalla] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 15
execute if score @s cl_sel matches 6 if entity @s[tag=sub_asesino] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 16
execute if score @s cl_sel matches 6 if entity @s[tag=sub_domador] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 17
execute if score @s cl_sel matches 6 if entity @s[tag=sub_cazador_jefes] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 18
execute if score @s cl_sel matches 6 if entity @s[tag=sub_comandante] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 19
execute if score @s cl_sel matches 6 if entity @s[tag=sub_herrero] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 20
execute if score @s cl_sel matches 6 if entity @s[tag=sub_lore_builder] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 21
execute if score @s cl_sel matches 6 if entity @s[tag=sub_roleplayer] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 22
execute if score @s cl_sel matches 6 if entity @s[tag=sub_storyteller] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 23
execute if score @s cl_sel matches 6 if entity @s[tag=sub_bardo] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 24
execute if score @s cl_sel matches 6 if entity @s[tag=sub_cronista] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 25
execute if score @s cl_sel matches 6 if entity @s[tag=sub_mercader] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 26
execute if score @s cl_sel matches 6 if entity @s[tag=sub_lider_faccion] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 27
execute if score @s cl_sel matches 6 if entity @s[tag=sub_investigador] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 28
execute if score @s cl_sel matches 6 if entity @s[tag=sub_game_master] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 29
execute if score @s cl_sel matches 6 if entity @s[tag=sub_cartografo] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 30
execute if score @s cl_sel matches 6 if entity @s[tag=sub_farmer] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 31
execute if score @s cl_sel matches 6 if entity @s[tag=sub_machinery] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 32
execute if score @s cl_sel matches 6 if entity @s[tag=sub_organizer] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 33
execute if score @s cl_sel matches 6 if entity @s[tag=sub_cocinero] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 34
execute if score @s cl_sel matches 6 if entity @s[tag=sub_botanico] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 35
execute if score @s cl_sel matches 6 if entity @s[tag=sub_encantador] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 36
execute if score @s cl_sel matches 6 if entity @s[tag=sub_logistico] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 37
execute if score @s cl_sel matches 6 if entity @s[tag=sub_alquimista] if score @s skilltree_next matches -1 run scoreboard players set @s skilltree_next 38
execute if score @s cl_sel matches 6 unless entity @s[tag=sub_minero] unless entity @s[tag=sub_decorador] unless entity @s[tag=sub_builder] unless entity @s[tag=sub_paisajista] unless entity @s[tag=sub_arquitecto_medieval] unless entity @s[tag=sub_ingeniero_civil] unless entity @s[tag=sub_aplanador] unless entity @s[tag=sub_espeleologo] unless entity @s[tag=sub_naviero] unless entity @s[tag=sub_escultor] unless entity @s[tag=sub_pvp] unless entity @s[tag=sub_pve] unless entity @s[tag=sub_tanque] unless entity @s[tag=sub_healer] unless entity @s[tag=sub_arquero] unless entity @s[tag=sub_mago_batalla] unless entity @s[tag=sub_asesino] unless entity @s[tag=sub_domador] unless entity @s[tag=sub_cazador_jefes] unless entity @s[tag=sub_comandante] unless entity @s[tag=sub_herrero] unless entity @s[tag=sub_lore_builder] unless entity @s[tag=sub_roleplayer] unless entity @s[tag=sub_storyteller] unless entity @s[tag=sub_bardo] unless entity @s[tag=sub_cronista] unless entity @s[tag=sub_mercader] unless entity @s[tag=sub_lider_faccion] unless entity @s[tag=sub_investigador] unless entity @s[tag=sub_game_master] unless entity @s[tag=sub_cartografo] unless entity @s[tag=sub_farmer] unless entity @s[tag=sub_machinery] unless entity @s[tag=sub_organizer] unless entity @s[tag=sub_cocinero] unless entity @s[tag=sub_botanico] unless entity @s[tag=sub_encantador] unless entity @s[tag=sub_logistico] unless entity @s[tag=sub_alquimista] run openguiscreen clases_skilltree_sub_terreneitor
execute if score @s skilltree_next matches 0.. run scoreboard players operation @s st_cur = @s skilltree_next
execute if score @s skilltree_next matches 0 run openguiscreen clases_skilltree_mi_sub_minero
execute if score @s skilltree_next matches 1 run openguiscreen clases_skilltree_mi_sub_decorador
execute if score @s skilltree_next matches 2 run openguiscreen clases_skilltree_mi_sub_builder
execute if score @s skilltree_next matches 3 run openguiscreen clases_skilltree_mi_sub_paisajista
execute if score @s skilltree_next matches 4 run openguiscreen clases_skilltree_mi_sub_arquitecto_medieval
execute if score @s skilltree_next matches 5 run openguiscreen clases_skilltree_mi_sub_ingeniero_civil
execute if score @s skilltree_next matches 6 run openguiscreen clases_skilltree_mi_sub_aplanador
execute if score @s skilltree_next matches 7 run openguiscreen clases_skilltree_mi_sub_espeleologo
execute if score @s skilltree_next matches 8 run openguiscreen clases_skilltree_mi_sub_naviero
execute if score @s skilltree_next matches 9 run openguiscreen clases_skilltree_mi_sub_escultor
execute if score @s skilltree_next matches 10 run openguiscreen clases_skilltree_mi_sub_pvp
execute if score @s skilltree_next matches 11 run openguiscreen clases_skilltree_mi_sub_pve
execute if score @s skilltree_next matches 12 run openguiscreen clases_skilltree_mi_sub_tanque
execute if score @s skilltree_next matches 13 run openguiscreen clases_skilltree_mi_sub_healer
execute if score @s skilltree_next matches 14 run openguiscreen clases_skilltree_mi_sub_arquero
execute if score @s skilltree_next matches 15 run openguiscreen clases_skilltree_mi_sub_mago_batalla
execute if score @s skilltree_next matches 16 run openguiscreen clases_skilltree_mi_sub_asesino
execute if score @s skilltree_next matches 17 run openguiscreen clases_skilltree_mi_sub_domador
execute if score @s skilltree_next matches 18 run openguiscreen clases_skilltree_mi_sub_cazador_jefes
execute if score @s skilltree_next matches 19 run openguiscreen clases_skilltree_mi_sub_comandante
execute if score @s skilltree_next matches 20 run openguiscreen clases_skilltree_mi_sub_herrero
execute if score @s skilltree_next matches 21 run openguiscreen clases_skilltree_mi_sub_lore_builder
execute if score @s skilltree_next matches 22 run openguiscreen clases_skilltree_mi_sub_roleplayer
execute if score @s skilltree_next matches 23 run openguiscreen clases_skilltree_mi_sub_storyteller
execute if score @s skilltree_next matches 24 run openguiscreen clases_skilltree_mi_sub_bardo
execute if score @s skilltree_next matches 25 run openguiscreen clases_skilltree_mi_sub_cronista
execute if score @s skilltree_next matches 26 run openguiscreen clases_skilltree_mi_sub_mercader
execute if score @s skilltree_next matches 27 run openguiscreen clases_skilltree_mi_sub_lider_faccion
execute if score @s skilltree_next matches 28 run openguiscreen clases_skilltree_mi_sub_investigador
execute if score @s skilltree_next matches 29 run openguiscreen clases_skilltree_mi_sub_game_master
execute if score @s skilltree_next matches 30 run openguiscreen clases_skilltree_mi_sub_cartografo
execute if score @s skilltree_next matches 31 run openguiscreen clases_skilltree_mi_sub_farmer
execute if score @s skilltree_next matches 32 run openguiscreen clases_skilltree_mi_sub_machinery
execute if score @s skilltree_next matches 33 run openguiscreen clases_skilltree_mi_sub_organizer
execute if score @s skilltree_next matches 34 run openguiscreen clases_skilltree_mi_sub_cocinero
execute if score @s skilltree_next matches 35 run openguiscreen clases_skilltree_mi_sub_botanico
execute if score @s skilltree_next matches 36 run openguiscreen clases_skilltree_mi_sub_encantador
execute if score @s skilltree_next matches 37 run openguiscreen clases_skilltree_mi_sub_logistico
execute if score @s skilltree_next matches 38 run openguiscreen clases_skilltree_mi_sub_alquimista
