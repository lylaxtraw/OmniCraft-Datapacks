scoreboard players set #found hcfg 1
scoreboard players add @s prank_rep_n 1
tellraw @a[tag=clases_staff] [{"text":"[Reporte de pranks] ","color":"red"},{"selector":"@a[tag=prank_reporter,limit=1]"},{"text":" reportó a "},{"selector":"@s"},{"text":" (nivel P"},{"score":{"name":"@s","objective":"prank_lvl"}},{"text":", reportes acumulados: "},{"score":{"name":"@s","objective":"prank_rep_n"}},{"text":")."}]
tellraw @a[tag=prank_reporter] [{"text":"Reporte enviado al staff sobre ","color":"green"},{"selector":"@s"},{"text":"."}]
