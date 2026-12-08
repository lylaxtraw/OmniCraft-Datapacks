scoreboard players set @s afk_state 0
execute if entity @s[tag=cl_constructor] run function clases:admin/faccion/actualizar
execute if entity @s[tag=cl_luchador] run function clases:admin/faccion/actualizar
execute if entity @s[tag=cl_roleador] run function clases:admin/faccion/actualizar
execute if entity @s[tag=cl_tecnico] run function clases:admin/faccion/actualizar
execute if entity @s[tag=cl_casual] run function clases:admin/faccion/actualizar
execute if entity @s[tag=cl_terreneitor] run function clases:admin/faccion/actualizar
execute unless entity @s[tag=cl_constructor] unless entity @s[tag=cl_luchador] unless entity @s[tag=cl_roleador] unless entity @s[tag=cl_tecnico] unless entity @s[tag=cl_casual] unless entity @s[tag=cl_terreneitor] run team leave @s
tellraw @s {"text":"AFK desactivado; tu equipo de clase/facción fue restaurado.","color":"green"}
function clases:pranks/insignia
