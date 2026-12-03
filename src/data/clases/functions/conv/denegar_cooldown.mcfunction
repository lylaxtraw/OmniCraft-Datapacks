scoreboard players operation @s conv_minutes = @s conv_cd
scoreboard players add @s conv_minutes 1199
scoreboard players operation @s conv_minutes /= #1200 hcfg
tellraw @s [{"text":"Conversión denegada: espera ","color":"red"},{"score":{"name":"@s","objective":"conv_minutes"},"color":"yellow"},{"text":" min conectados.","color":"red"}]
openguiscreen clases_conversion_denegada
