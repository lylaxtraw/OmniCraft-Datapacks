execute as @a[scores={hreq=1..}] run function clases:admin/horas/avisar_jugador
tellraw @s {"text":"Avisos semanales enviados a quienes aun no cumplen su requisito.","color":"yellow"}
