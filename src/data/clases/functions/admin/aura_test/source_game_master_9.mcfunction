scoreboard players set @s sub_game_master 9
effect give @a[distance=..16] minecraft:night_vision 180 0 true
effect give @a[distance=..16] minecraft:slow_falling 180 0 true
tellraw @a[distance=..16] {"text": "Prueba: Game master nivel 9", "color": "gold"}
