execute if entity @s[tag=sub_cazador_jefes] run tellraw @s {"text":"Recompensa Lootr de cazador_jefes concedida.","color":"green"}
execute unless entity @s[tag=sub_cazador_jefes] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase cazador_jefes.","color":"red"}
advancement revoke @s only clases:lootr/cazador_jefes
