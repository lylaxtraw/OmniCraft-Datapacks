tellraw @s {"text": "Se borrarán TODOS tus niveles, XP y perks de clases. ¿Seguro?", "color": "red"}
tellraw @s {"text": "[Sí, reiniciar todo]", "color": "dark_red", "clickEvent": {"action": "run_command", "value": "/trigger skilltree set 901"}, "hoverEvent": {"action": "show_text", "contents": "Esto no se puede deshacer"}}
tellraw @s {"text":"[No, volver]","color":"green","clickEvent":{"action":"run_command","value":"/trigger skilltree set 1"},"hoverEvent":{"action":"show_text","contents":"No se reiniciara nada"}}
