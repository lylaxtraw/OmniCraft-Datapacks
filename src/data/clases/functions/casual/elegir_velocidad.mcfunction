execute unless score @s casual_picks > @s casual_used run tellraw @s {"text":"No tienes puntos de Casual disponibles.","color":"red"}
execute unless score @s casual_picks > @s casual_used run return 0
scoreboard players add @s casual_velocidad 1
scoreboard players add @s casual_used 1
function clases:perks/casual/segundo
tellraw @s {"text": "Recompensa de Casual elegida: velocidad.", "color": "green"}
