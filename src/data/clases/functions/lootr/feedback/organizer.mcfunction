execute if entity @s[tag=sub_organizer] run tellraw @s {"text":"Recompensa Lootr de organizer concedida.","color":"green"}
execute unless entity @s[tag=sub_organizer] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase organizer.","color":"red"}
advancement revoke @s only clases:lootr/organizer
