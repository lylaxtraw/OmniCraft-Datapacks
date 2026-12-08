scoreboard players set #prank_timer hcfg 0
execute as @a[scores={prank_set=1}] run function clases:pranks/insignia
execute as @a[scores={prank_set=0},tag=!prank_avisado] run tellraw @s {"text":"Aún no elegiste tu nivel de prank. Usa /trigger pranks para elegirlo.","color":"light_purple"}
tag @a[scores={prank_set=0},tag=!prank_avisado] add prank_avisado
