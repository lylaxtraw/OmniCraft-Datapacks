scoreboard players set @s sub_storyteller 7
effect give @a[distance=..16] minecraft:regeneration 180 1 true
effect give @a[distance=..16] minecraft:glowing 180 0 true
tellraw @a[distance=..16] {"text": "Prueba: Storyteller nivel 7", "color": "gold"}
