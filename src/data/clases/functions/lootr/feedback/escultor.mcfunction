execute if entity @s[tag=sub_escultor] run tellraw @s {"text":"Recompensa Lootr de escultor concedida.","color":"green"}
execute unless entity @s[tag=sub_escultor] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase escultor.","color":"red"}
advancement revoke @s only clases:lootr/escultor
