execute if score @s skilltree matches 21..26 run scoreboard players set @s ui_ok 0
execute if score @s skilltree matches 201..239 run scoreboard players set @s ui_ok 0
execute if score @s skilltree matches 3 if score @s cl_sel matches 0 run openguiscreen clases_skilltree_classes
execute if score @s skilltree matches 3 if score @s cl_sel matches 1.. run function clases:menu/skilltree_owned_class
execute if score @s skilltree matches 2 if score @s cl_sel matches 0 run openguiscreen clases_skilltree_classes
execute if score @s skilltree matches 2 if score @s cl_sel matches 1.. run function clases:menu/skilltree_owned_sub
execute if score @s skilltree matches 3 if score @s cl_sel matches 0 run openguiscreen clases_skilltree_classes
execute if score @s skilltree matches 3 if score @s cl_sel matches 1.. run function clases:menu/skilltree_owned_class
execute if score @s skilltree matches 4 run function clases:menu/skilltree_previous
execute if score @s skilltree matches 5 run function clases:menu/skilltree_next
scoreboard players enable @s skilltree
execute if score @s skilltree matches 99 run function clases:menu/main
execute if score @s skilltree matches 1 run openguiscreen clases_skilltree_summary
execute if score @s skilltree matches 11 run openguiscreen clases_skilltree_info_clase_constructor
execute if score @s skilltree matches 21 if score @s cl_sel matches 0 run function clases:menu/elegir_clase_constructor
execute if score @s skilltree matches 12 run openguiscreen clases_skilltree_info_clase_luchador
execute if score @s skilltree matches 22 if score @s cl_sel matches 0 run function clases:menu/elegir_clase_luchador
execute if score @s skilltree matches 13 run openguiscreen clases_skilltree_info_clase_roleador
execute if score @s skilltree matches 23 if score @s cl_sel matches 0 run function clases:menu/elegir_clase_roleador
execute if score @s skilltree matches 14 run openguiscreen clases_skilltree_info_clase_tecnico
execute if score @s skilltree matches 24 if score @s cl_sel matches 0 run function clases:menu/elegir_clase_tecnico
execute if score @s skilltree matches 15 run openguiscreen clases_skilltree_info_clase_casual
execute if score @s skilltree matches 25 if score @s cl_sel matches 0 run function clases:menu/elegir_clase_casual
execute if score @s skilltree matches 16 run openguiscreen clases_skilltree_info_clase_terreneitor
execute if score @s skilltree matches 26 if score @s cl_sel matches 0 run function clases:menu/elegir_clase_terreneitor
execute if score @s skilltree matches 101 run openguiscreen clases_skilltree_info_sub_minero
execute if score @s skilltree matches 201 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_minero
execute if score @s skilltree matches 201 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_minero
execute if score @s skilltree matches 102 run openguiscreen clases_skilltree_info_sub_decorador
execute if score @s skilltree matches 202 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_decorador
execute if score @s skilltree matches 202 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_decorador
execute if score @s skilltree matches 103 run openguiscreen clases_skilltree_info_sub_builder
execute if score @s skilltree matches 203 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_builder
execute if score @s skilltree matches 203 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_builder
execute if score @s skilltree matches 104 run openguiscreen clases_skilltree_info_sub_paisajista
execute if score @s skilltree matches 204 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_paisajista
execute if score @s skilltree matches 204 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_paisajista
execute if score @s skilltree matches 105 run openguiscreen clases_skilltree_info_sub_arquitecto_medieval
execute if score @s skilltree matches 205 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_arquitecto_medieval
execute if score @s skilltree matches 205 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_arquitecto_medieval
execute if score @s skilltree matches 106 run openguiscreen clases_skilltree_info_sub_ingeniero_civil
execute if score @s skilltree matches 206 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_ingeniero_civil
execute if score @s skilltree matches 206 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_ingeniero_civil
execute if score @s skilltree matches 107 run openguiscreen clases_skilltree_info_sub_aplanador
execute if score @s skilltree matches 207 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_aplanador
execute if score @s skilltree matches 207 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_aplanador
execute if score @s skilltree matches 108 run openguiscreen clases_skilltree_info_sub_espeleologo
execute if score @s skilltree matches 208 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_espeleologo
execute if score @s skilltree matches 208 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_espeleologo
execute if score @s skilltree matches 109 run openguiscreen clases_skilltree_info_sub_naviero
execute if score @s skilltree matches 209 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_naviero
execute if score @s skilltree matches 209 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_naviero
execute if score @s skilltree matches 110 run openguiscreen clases_skilltree_info_sub_escultor
execute if score @s skilltree matches 210 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_escultor
execute if score @s skilltree matches 210 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_escultor
execute if score @s skilltree matches 111 run openguiscreen clases_skilltree_info_sub_pvp
execute if score @s skilltree matches 211 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_pvp
execute if score @s skilltree matches 211 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_pvp
execute if score @s skilltree matches 112 run openguiscreen clases_skilltree_info_sub_pve
execute if score @s skilltree matches 212 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_pve
execute if score @s skilltree matches 212 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_pve
execute if score @s skilltree matches 113 run openguiscreen clases_skilltree_info_sub_tanque
execute if score @s skilltree matches 213 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_tanque
execute if score @s skilltree matches 213 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_tanque
execute if score @s skilltree matches 114 run openguiscreen clases_skilltree_info_sub_healer
execute if score @s skilltree matches 214 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_healer
execute if score @s skilltree matches 214 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_healer
execute if score @s skilltree matches 115 run openguiscreen clases_skilltree_info_sub_arquero
execute if score @s skilltree matches 215 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_arquero
execute if score @s skilltree matches 215 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_arquero
execute if score @s skilltree matches 116 run openguiscreen clases_skilltree_info_sub_mago_batalla
execute if score @s skilltree matches 216 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_mago_batalla
execute if score @s skilltree matches 216 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_mago_batalla
execute if score @s skilltree matches 117 run openguiscreen clases_skilltree_info_sub_asesino
execute if score @s skilltree matches 217 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_asesino
execute if score @s skilltree matches 217 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_asesino
execute if score @s skilltree matches 118 run openguiscreen clases_skilltree_info_sub_domador
execute if score @s skilltree matches 218 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_domador
execute if score @s skilltree matches 218 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_domador
execute if score @s skilltree matches 119 run openguiscreen clases_skilltree_info_sub_cazador_jefes
execute if score @s skilltree matches 219 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_cazador_jefes
execute if score @s skilltree matches 219 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_cazador_jefes
execute if score @s skilltree matches 120 run openguiscreen clases_skilltree_info_sub_comandante
execute if score @s skilltree matches 220 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_comandante
execute if score @s skilltree matches 220 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_comandante
execute if score @s skilltree matches 121 run openguiscreen clases_skilltree_info_sub_herrero
execute if score @s skilltree matches 221 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_herrero
execute if score @s skilltree matches 221 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_herrero
execute if score @s skilltree matches 122 run openguiscreen clases_skilltree_info_sub_lore_builder
execute if score @s skilltree matches 222 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_lore_builder
execute if score @s skilltree matches 222 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_lore_builder
execute if score @s skilltree matches 123 run openguiscreen clases_skilltree_info_sub_roleplayer
execute if score @s skilltree matches 223 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_roleplayer
execute if score @s skilltree matches 223 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_roleplayer
execute if score @s skilltree matches 124 run openguiscreen clases_skilltree_info_sub_storyteller
execute if score @s skilltree matches 224 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_storyteller
execute if score @s skilltree matches 224 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_storyteller
execute if score @s skilltree matches 125 run openguiscreen clases_skilltree_info_sub_bardo
execute if score @s skilltree matches 225 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_bardo
execute if score @s skilltree matches 225 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_bardo
execute if score @s skilltree matches 126 run openguiscreen clases_skilltree_info_sub_cronista
execute if score @s skilltree matches 226 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_cronista
execute if score @s skilltree matches 226 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_cronista
execute if score @s skilltree matches 127 run openguiscreen clases_skilltree_info_sub_mercader
execute if score @s skilltree matches 227 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_mercader
execute if score @s skilltree matches 227 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_mercader
execute if score @s skilltree matches 128 run openguiscreen clases_skilltree_info_sub_lider_faccion
execute if score @s skilltree matches 228 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_lider_faccion
execute if score @s skilltree matches 228 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_lider_faccion
execute if score @s skilltree matches 129 run openguiscreen clases_skilltree_info_sub_investigador
execute if score @s skilltree matches 229 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_investigador
execute if score @s skilltree matches 229 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_investigador
execute if score @s skilltree matches 130 run openguiscreen clases_skilltree_info_sub_game_master
execute if score @s skilltree matches 230 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_game_master
execute if score @s skilltree matches 230 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_game_master
execute if score @s skilltree matches 131 run openguiscreen clases_skilltree_info_sub_cartografo
execute if score @s skilltree matches 231 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_cartografo
execute if score @s skilltree matches 231 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_cartografo
execute if score @s skilltree matches 132 run openguiscreen clases_skilltree_info_sub_farmer
execute if score @s skilltree matches 232 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_farmer
execute if score @s skilltree matches 232 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_farmer
execute if score @s skilltree matches 133 run openguiscreen clases_skilltree_info_sub_machinery
execute if score @s skilltree matches 233 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_machinery
execute if score @s skilltree matches 233 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_machinery
execute if score @s skilltree matches 134 run openguiscreen clases_skilltree_info_sub_organizer
execute if score @s skilltree matches 234 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_organizer
execute if score @s skilltree matches 234 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_organizer
execute if score @s skilltree matches 135 run openguiscreen clases_skilltree_info_sub_cocinero
execute if score @s skilltree matches 235 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_cocinero
execute if score @s skilltree matches 235 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_cocinero
execute if score @s skilltree matches 136 run openguiscreen clases_skilltree_info_sub_botanico
execute if score @s skilltree matches 236 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_botanico
execute if score @s skilltree matches 236 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_botanico
execute if score @s skilltree matches 137 run openguiscreen clases_skilltree_info_sub_encantador
execute if score @s skilltree matches 237 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_encantador
execute if score @s skilltree matches 237 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_encantador
execute if score @s skilltree matches 138 run openguiscreen clases_skilltree_info_sub_logistico
execute if score @s skilltree matches 238 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_logistico
execute if score @s skilltree matches 238 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_logistico
execute if score @s skilltree matches 139 run openguiscreen clases_skilltree_info_sub_alquimista
execute if score @s skilltree matches 239 if score @s sub_sel matches 0 run function clases:menu/elegir_sub_alquimista
execute if score @s skilltree matches 239 if score @s sub_sel matches 99 run function clases:menu/elegir_sub_alquimista
execute if score @s skilltree matches 900 run openguiscreen clases_skilltree_reset
execute if score @s skilltree matches 901 run function clases:reset/todo
execute if score @s skilltree matches 500 run openguiscreen clases_skilltree_casual
execute if score @s skilltree matches 501 run function clases:casual/elegir_vida
execute if score @s skilltree matches 502 run function clases:casual/elegir_danio
execute if score @s skilltree matches 503 run function clases:casual/elegir_velocidad
execute if score @s skilltree matches 504 run function clases:casual/elegir_xp
execute if score @s skilltree matches 21 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 22 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 23 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 24 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 25 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 26 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 201 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 202 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 203 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 204 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 205 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 206 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 207 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 208 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 209 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 210 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 211 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 212 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 213 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 214 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 215 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 216 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 217 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 218 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 219 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 220 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 221 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 222 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 223 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 224 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 225 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 226 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 227 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 228 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 229 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 230 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 231 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 232 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 233 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 234 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 235 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 236 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 237 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 238 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
execute if score @s skilltree matches 239 unless score @s ui_ok matches 1 run tellraw @s {"text":"Accion denegada: ya elegiste esta opcion o no cumples los requisitos.","color":"red"}
scoreboard players set @s skilltree 0
