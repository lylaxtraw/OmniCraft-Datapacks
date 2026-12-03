scoreboard players set @s sub_storyteller 10
effect give @a[distance=..16] minecraft:glowing 180 0 true
effect give @a[distance=..16] minecraft:regeneration 180 1 true
tellraw @a[distance=..16] {"text": "Prueba: Storyteller nivel 10", "color": "gold"}
