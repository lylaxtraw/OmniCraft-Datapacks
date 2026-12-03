execute if entity @s[tag=sub_arquero] run tellraw @s {"text":"Recompensa Lootr de arquero concedida.","color":"green"}
execute unless entity @s[tag=sub_arquero] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase arquero.","color":"red"}
advancement revoke @s only clases:lootr/arquero
