execute if entity @s[tag=sub_domador] run tellraw @s {"text":"Recompensa Lootr de domador concedida.","color":"green"}
execute unless entity @s[tag=sub_domador] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase domador.","color":"red"}
advancement revoke @s only clases:lootr/domador
