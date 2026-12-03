tellraw @s {"text": "══ Perks de Luchador ══", "color": "gold", "bold": true}
tellraw @s [{"text": "Nivel de clase: ", "color": "aqua"}, {"score": {"name": "@s", "objective": "cl_luchador"}, "color": "yellow"}]
tellraw @s {"text":"[Usar Espíritu de combate]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger perks set 96"},"hoverEvent":{"action":"show_text","contents":"Habilidad activa de clase; enfriamiento según tu nivel"}}
tellraw @s {"text": "+2% de daño de ataque por cada 10 niveles (máximo +8%).", "color": "gray"}
tellraw @s {"text": "[← Pestañas de perks]", "color": "yellow", "clickEvent": {"action": "run_command", "value": "/trigger perks set 1"}, "hoverEvent": {"action": "show_text", "contents": "Volver al selector de pestañas"}}
