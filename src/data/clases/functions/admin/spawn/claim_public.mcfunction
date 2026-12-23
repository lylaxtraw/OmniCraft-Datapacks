# El comando de OPAC no puede ir dentro de una funcion: al cargar el datapack el
# servidor aun no existe y OPAC falla ("Failed to load function"). Se ejecuta a mano.
tellraw @s [{"text":"[Spawn] Crea el claim del servidor a mano (una sola vez), parado en el spawn:","color":"yellow"}]
tellraw @s [{"text":"  1) ","color":"gray"},{"text":"[Copiar comando de claim]","color":"green","clickEvent":{"action":"suggest_command","value":"/openpac-claims server claim from-block-pos ~-1000 ~-1000 to-block-pos ~1000 ~1000"},"hoverEvent":{"action":"show_text","contents":"Pone el comando en el chat; revisa y presiona Enter"}}]
tellraw @s [{"text":"  2) Abre el menu de OPAC (tecla ' ), entra a la config del claim del servidor y deja el acceso de todos los jugadores (Every) para interactuar, abrir y construir.","color":"gray"}]
tellraw @s [{"text":"  Si el claim ya existe, solo haz el paso 2.","color":"gray"}]
