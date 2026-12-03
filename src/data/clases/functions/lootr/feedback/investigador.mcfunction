execute if entity @s[tag=sub_investigador] run tellraw @s {"text":"Recompensa Lootr de investigador concedida.","color":"green"}
execute unless entity @s[tag=sub_investigador] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase investigador.","color":"red"}
advancement revoke @s only clases:lootr/investigador
