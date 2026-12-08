function clases:pranks/slot_guardar
scoreboard players set @s prank_req 2
data remove storage clases:pranks tmp
tellraw @s {"text":"El staff programó tu cambio de nivel de prank:","color":"green","bold":true}
function clases:pranks/slot_mostrar
function clases:pranks/costo_chat
title @s title {"text":"Cambio de prank programado","color":"light_purple"}
title @s subtitle {"text":"Revisa el chat o /trigger pranks set 4","color":"gray"}
openguiscreen clases_pranks_estado_programada
tellraw @a[tag=clases_staff] [{"text":"[Pranks] Programado para ","color":"green"},{"selector":"@s"},{"text":"."}]
