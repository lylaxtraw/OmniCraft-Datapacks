execute unless score @s prank_req matches 1.. run tellraw @s {"text":"No tienes ninguna solicitud de cambio de nivel.","color":"gray"}
execute unless score @s prank_req matches 1.. run openguiscreen clases_pranks_estado_sin
execute if score @s prank_req matches 1 run tellraw @s [{"text":"Solicitud pendiente: P","color":"yellow"},{"score":{"name":"@s","objective":"prank_lvl"}},{"text":" → P"},{"score":{"name":"@s","objective":"prank_req_to"}},{"text":". El staff aún no define dónde ni cuándo."}]
execute if score @s prank_req matches 1 run openguiscreen clases_pranks_estado_pendiente
execute if score @s prank_req matches 2 run tellraw @s [{"text":"Cambio programado: P","color":"green"},{"score":{"name":"@s","objective":"prank_lvl"}},{"text":" → P"},{"score":{"name":"@s","objective":"prank_req_to"}}]
execute if score @s prank_req matches 2 run function clases:pranks/slot_mostrar
execute if score @s prank_req matches 2 run openguiscreen clases_pranks_estado_programada
execute if score @s prank_req matches 1.. run function clases:pranks/costo_chat
