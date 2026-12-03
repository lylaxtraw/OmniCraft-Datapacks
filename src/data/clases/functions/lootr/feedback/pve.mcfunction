execute if entity @s[tag=sub_pve] run tellraw @s {"text":"Recompensa Lootr de pve concedida.","color":"green"}
execute unless entity @s[tag=sub_pve] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase pve.","color":"red"}
advancement revoke @s only clases:lootr/pve
