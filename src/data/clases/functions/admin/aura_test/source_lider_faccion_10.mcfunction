scoreboard players set @s sub_lider_faccion 10
effect give @a[distance=..16] minecraft:glowing 180 0 true
effect give @a[distance=..16] minecraft:speed 180 1 true
effect give @a[distance=..16] minecraft:resistance 180 1 true
tellraw @a[distance=..16] {"text": "Prueba: Líder de facción nivel 10", "color": "gold"}
