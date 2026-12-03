execute if entity @s[tag=sub_tanque] run tellraw @s {"text":"Recompensa Lootr de tanque concedida.","color":"green"}
execute unless entity @s[tag=sub_tanque] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase tanque.","color":"red"}
advancement revoke @s only clases:lootr/tanque
