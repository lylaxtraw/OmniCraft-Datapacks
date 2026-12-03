execute if entity @s[tag=sub_espeleologo] run tellraw @s {"text":"Recompensa Lootr de espeleologo concedida.","color":"green"}
execute unless entity @s[tag=sub_espeleologo] run tellraw @s {"text":"Acceso denegado: esta recompensa requiere la subclase espeleologo.","color":"red"}
advancement revoke @s only clases:lootr/espeleologo
