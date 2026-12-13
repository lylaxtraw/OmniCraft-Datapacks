execute if score @s rtp_cd matches 1.. run tellraw @s {"text":"Espera unos segundos antes de volver a usar el RTP.","color":"red"}
execute if score @s rtp_cd matches 1.. run return 0
scoreboard players set @s rtp_cd 600
function clases:admin/spawn/rtp
