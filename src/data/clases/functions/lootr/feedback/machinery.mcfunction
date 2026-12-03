execute if entity @s[tag=sub_machinery] run tellraw @s {"text":"Recompensa Lootr de machinery concedida.","color":"green"}
execute unless entity @s[tag=sub_machinery] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase machinery.","color":"red"}
advancement revoke @s only clases:lootr/machinery
