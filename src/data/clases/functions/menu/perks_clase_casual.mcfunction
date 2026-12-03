tellraw @s {"text": "══ Perks de Casual ══", "color": "gold", "bold": true}
tellraw @s [{"text": "Nivel de clase: ", "color": "aqua"}, {"score": {"name": "@s", "objective": "cl_casual"}, "color": "yellow"}]
tellraw @s {"text": "Cada hito de 10 niveles da un punto para elegir un perk de Casual.", "color": "gray"}
tellraw @s [{"text": "Puntos de Casual: ", "color": "gray"}, {"score": {"name": "@s", "objective": "casual_picks"}, "color": "yellow"}, {"text": " · gastados: ", "color": "gray"}, {"score": {"name": "@s", "objective": "casual_used"}, "color": "yellow"}]
tellraw @s [{"text": "Vida: ", "color": "green"}, {"score": {"name": "@s", "objective": "casual_vida"}, "color": "yellow"}]
tellraw @s [{"text": "Daño: ", "color": "green"}, {"score": {"name": "@s", "objective": "casual_danio"}, "color": "yellow"}]
tellraw @s [{"text": "Velocidad: ", "color": "green"}, {"score": {"name": "@s", "objective": "casual_velocidad"}, "color": "yellow"}]
tellraw @s [{"text": "XP: ", "color": "green"}, {"score": {"name": "@s", "objective": "casual_xp"}, "color": "yellow"}]
tellraw @s {"text": "[Elegir perk de Casual]", "color": "gold", "clickEvent": {"action": "run_command", "value": "/trigger skilltree set 500"}, "hoverEvent": {"action": "show_text", "contents": "Gastar un punto disponible"}}
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
