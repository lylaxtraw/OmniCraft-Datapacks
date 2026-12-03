execute if entity @s[tag=sub_logistico] run tellraw @s {"text":"Recompensa Lootr de logistico concedida.","color":"green"}
execute unless entity @s[tag=sub_logistico] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase logistico.","color":"red"}
advancement revoke @s only clases:lootr/logistico
