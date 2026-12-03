execute if entity @s[tag=sub_farmer] run tellraw @s {"text":"Recompensa Lootr de farmer concedida.","color":"green"}
execute unless entity @s[tag=sub_farmer] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase farmer.","color":"red"}
advancement revoke @s only clases:lootr/farmer
