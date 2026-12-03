scoreboard players set @s sub_game_master 10
effect give @a[distance=..16] minecraft:night_vision 180 0 true
effect give @a[distance=..16] minecraft:glowing 180 0 true
effect give @a[distance=..16] minecraft:slow_falling 180 0 true
tellraw @a[distance=..16] {"text": "Prueba: Game master nivel 10", "color": "gold"}
