scoreboard players operation @s prank_lvl = @s prank_sel
scoreboard players set @s prank_set 1
function clases:pranks/insignia
tellraw @s {"text":"Elegiste tu nivel de prank (la primera elección no tiene costo). Para cambiarlo después tendrás que pedirlo al staff.","color":"green"}
tellraw @a[tag=clases_staff] [{"selector":"@s"},{"text":" eligió su nivel de prank inicial: P","color":"gray"},{"score":{"name":"@s","objective":"prank_lvl"}}]
function clases:pranks/ver_mi_nivel
