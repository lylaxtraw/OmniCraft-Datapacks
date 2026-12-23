# Restaura el equipo de clase/facción (prefijo del chat) de un jugador que se quedó sin él.
# Se ejecuta como el jugador. Solo actúa si conserva el tag de su clase.
execute unless entity @s[tag=cl_constructor] unless entity @s[tag=cl_luchador] unless entity @s[tag=cl_roleador] unless entity @s[tag=cl_tecnico] unless entity @s[tag=cl_casual] unless entity @s[tag=cl_terreneitor] run return 0
function clases:admin/faccion/actualizar
