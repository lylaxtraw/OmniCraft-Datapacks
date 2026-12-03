execute if entity @s[tag=sub_comandante] run tellraw @s {"text":"Recompensa Lootr de comandante concedida.","color":"green"}
execute unless entity @s[tag=sub_comandante] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase comandante.","color":"red"}
advancement revoke @s only clases:lootr/comandante
