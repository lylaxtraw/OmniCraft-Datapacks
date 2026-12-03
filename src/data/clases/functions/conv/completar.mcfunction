scoreboard players set @s conv_notified 1
tellraw @s [{"text":"Conversión confirmada: ","color":"gold"},{"score":{"name":"@s","objective":"conv_amount"},"color":"yellow"},{"text":" nivel(es) convertidos en ","color":"gold"},{"score":{"name":"@s","objective":"conv_gained"},"color":"green"},{"text":" XP de árbol. Cooldown: 3 minutos por nivel.","color":"gold"}]
openguiscreen clases_conversion_resultado
