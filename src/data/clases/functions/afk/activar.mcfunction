execute if score @s afk_state matches 1 run tellraw @s {"text":"Ya apareces como AFK en la lista de jugadores.","color":"yellow"}
execute unless score @s afk_state matches 1 run function clases:afk/activar_nuevo
