execute if entity @s[tag=sub_naviero] run tellraw @s {"text":"Recompensa Lootr de naviero concedida.","color":"green"}
execute unless entity @s[tag=sub_naviero] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase naviero.","color":"red"}
advancement revoke @s only clases:lootr/naviero
