scoreboard players remove @s prank_vale 1
scoreboard players set @s prank_inm 1
tellraw @a [{"selector":"@s"},{"text":" activó su inmunidad de prank. No se le puede hacer pranks hasta que el staff la cierre.","color":"aqua"}]
tellraw @s [{"text":"Inmunidad activada. Vales restantes: ","color":"green"},{"score":{"name":"@s","objective":"prank_vale"}}]
openguiscreen clases_pranks_inmunidad
