scoreboard players set #ok hcfg 0
execute if score @s prank_req matches 1.. run scoreboard players set #ok hcfg 1
execute if score #ok hcfg matches 0 run tellraw @s {"text":"No tienes ninguna solicitud que cancelar.","color":"gray"}
execute if score #ok hcfg matches 1 run function clases:pranks/limpiar_solicitud
execute if score #ok hcfg matches 1 run tellraw @s {"text":"Solicitud cancelada.","color":"yellow"}
execute if score #ok hcfg matches 1 run tellraw @a[tag=clases_staff] [{"text":"[Pranks] ","color":"light_purple"},{"selector":"@s"},{"text":" canceló su solicitud de cambio de nivel.","color":"gray"}]
function clases:pranks/estado
