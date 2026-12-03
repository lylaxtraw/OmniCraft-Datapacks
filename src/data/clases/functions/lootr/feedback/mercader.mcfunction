execute if entity @s[tag=sub_mercader] run tellraw @s {"text":"Recompensa Lootr de mercader concedida.","color":"green"}
execute unless entity @s[tag=sub_mercader] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase mercader.","color":"red"}
advancement revoke @s only clases:lootr/mercader
