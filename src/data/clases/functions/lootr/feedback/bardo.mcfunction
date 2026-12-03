execute if entity @s[tag=sub_bardo] run tellraw @s {"text":"Recompensa Lootr de bardo concedida.","color":"green"}
execute unless entity @s[tag=sub_bardo] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase bardo.","color":"red"}
advancement revoke @s only clases:lootr/bardo
