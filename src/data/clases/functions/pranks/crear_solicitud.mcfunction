scoreboard players operation @s prank_req_to = @s prank_sel
scoreboard players set @s prank_req 1
scoreboard players set @s prank_req_t 0
execute if score @s prank_req_to > @s prank_lvl run scoreboard players set @s prank_req_t 1
execute if score @s prank_req_to < @s prank_lvl run scoreboard players set @s prank_req_t 2
scoreboard players operation @s prank_req_m = @s prank_req_to
scoreboard players operation @s prank_req_m -= @s prank_lvl
execute if score @s prank_req_t matches 2 run scoreboard players operation @s prank_req_m *= #menos1 hcfg
execute if score @s prank_req_t matches 2 if score @s prank_lvl matches ..4 run scoreboard players set @s prank_req_m 0
scoreboard players set @s prank_req_vale 0
execute if score @s prank_req_t matches 2 if score @s prank_lvl matches 5 run scoreboard players set @s prank_req_vale 1
function clases:pranks/slot_alloc
tellraw @a[tag=clases_staff] [{"text":"[Pranks] ","color":"light_purple"},{"selector":"@s"},{"text":" pide cambiar de P","color":"yellow"},{"score":{"name":"@s","objective":"prank_lvl"}},{"text":" a P","color":"yellow"},{"score":{"name":"@s","objective":"prank_req_to"}},{"text":". "},{"text":"[Ver solicitudes]","color":"gold","clickEvent":{"action":"run_command","value":"/function clases:admin/pranks/solicitudes"}}]
tellraw @s {"text":"Solicitud enviada al staff. Te avisaremos dónde y cuándo entregar el pago.","color":"green"}
function clases:pranks/costo_chat
openguiscreen clases_pranks_estado_pendiente
