scoreboard players operation @s prank_lvl = @s prank_req_to
execute if score @s prank_req_vale matches 1 run scoreboard players add @s prank_vale 1
execute if score @s prank_req_vale matches 1 run tellraw @s {"text":"Recibiste 1 vale de inmunidad. Úsalo hoy desde /trigger pranks.","color":"aqua"}
function clases:pranks/limpiar_solicitud
function clases:pranks/insignia
tellraw @s {"text":"Tu nivel de prank fue cambiado.","color":"green","bold":true}
function clases:pranks/ver_mi_nivel
tellraw @a[tag=clases_staff] [{"text":"[Pranks] Cambio aplicado a ","color":"green"},{"selector":"@s"},{"text":": ahora P"},{"score":{"name":"@s","objective":"prank_lvl"}},{"text":". Verifica que el pago fue entregado."}]
