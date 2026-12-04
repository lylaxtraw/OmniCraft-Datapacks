scoreboard players set #top_timer hcfg 0
scoreboard players add #slot top_slot 1
execute if score #slot top_slot matches 7.. run scoreboard players set #slot top_slot 0
function clases:top/holo_actualizar
