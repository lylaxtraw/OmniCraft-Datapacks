scoreboard players operation @s hleft = @s hreq
scoreboard players operation @s hleft *= #3600 hcfg
execute if score @s hplay < @s hleft run tellraw @s {"text":"Aviso semanal: consulta /trigger horas; aun no alcanzas tu requisito.","color":"yellow"}
