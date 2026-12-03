scoreboard players set @s sub_comandante 10
function clases:perks/area/comandante/0/sync
effect give @a[distance=..16] minecraft:speed 180 1 true
effect give @a[distance=..16] minecraft:haste 180 1 true
effect give @a[distance=..16] minecraft:strength 180 1 true
tellraw @a[distance=..16] {"text": "Prueba: Comandante nivel 10", "color": "gold"}
