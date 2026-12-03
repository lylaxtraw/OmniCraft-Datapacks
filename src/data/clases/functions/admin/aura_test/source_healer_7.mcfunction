scoreboard players set @s sub_healer 7
effect give @a[distance=..16] minecraft:regeneration 180 1 true
effect give @a[distance=..16] minecraft:absorption 180 1 true
tellraw @a[distance=..16] {"text": "Prueba: Healer nivel 7", "color": "gold"}
