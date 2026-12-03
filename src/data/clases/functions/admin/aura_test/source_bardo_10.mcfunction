scoreboard players set @s sub_bardo 10
function clases:perks/area/bardo/0/sync
effect give @a[distance=..16] minecraft:haste 180 1 true
effect give @a[distance=..16] minecraft:speed 180 1 true
effect give @a[distance=..16] minecraft:regeneration 180 1 true
tellraw @a[distance=..16] {"text": "Prueba: Bardo nivel 10", "color": "gold"}
