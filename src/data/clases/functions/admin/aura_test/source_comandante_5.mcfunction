scoreboard players set @s sub_comandante 5
function clases:perks/area/comandante/0/sync
tellraw @a[distance=..16] {"text": "Prueba: Comandante nivel 5", "color": "gold"}
