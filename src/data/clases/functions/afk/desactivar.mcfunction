execute if score @s afk_state matches 1 run function clases:afk/desactivar_activo
execute unless score @s afk_state matches 1 run tellraw @s {"text":"No tenías el estado AFK activado.","color":"yellow"}
