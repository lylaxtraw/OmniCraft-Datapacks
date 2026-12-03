execute if entity @s[tag=sub_botanico] run tellraw @s {"text":"Recompensa Lootr de botanico concedida.","color":"green"}
execute unless entity @s[tag=sub_botanico] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase botanico.","color":"red"}
advancement revoke @s only clases:lootr/botanico
