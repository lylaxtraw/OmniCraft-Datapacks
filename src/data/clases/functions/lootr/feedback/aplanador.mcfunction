execute if entity @s[tag=sub_aplanador] run tellraw @s {"text":"Recompensa Lootr de aplanador concedida.","color":"green"}
execute unless entity @s[tag=sub_aplanador] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase aplanador.","color":"red"}
advancement revoke @s only clases:lootr/aplanador
