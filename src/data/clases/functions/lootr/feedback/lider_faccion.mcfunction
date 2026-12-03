execute if entity @s[tag=sub_lider_faccion] run tellraw @s {"text":"Recompensa Lootr de lider_faccion concedida.","color":"green"}
execute unless entity @s[tag=sub_lider_faccion] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase lider_faccion.","color":"red"}
advancement revoke @s only clases:lootr/lider_faccion
