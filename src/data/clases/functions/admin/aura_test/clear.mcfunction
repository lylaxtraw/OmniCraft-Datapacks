execute as @a run function clases:perks/area/comandante/0/clear
execute as @a run function clases:perks/area/bardo/0/clear
execute as @a run function clases:perks/area/bardo/1/clear
kill @e[type=minecraft:armor_stand,tag=clases_aura_test]
tellraw @s {"text":"Prueba de aura limpiada.","color":"yellow"}
