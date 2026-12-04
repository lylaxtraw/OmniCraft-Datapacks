eh delete top_spawn
eh delete top_spawn_0
eh delete top_spawn_1
eh delete top_spawn_2
eh delete top_spawn_3
eh delete top_spawn_4
eh delete top_spawn_5
eh delete top_spawn_6
execute at @e[type=minecraft:marker,tag=clases_top_marker,limit=1] run tp @s ~ ~ ~
eh createscoreboard top_spawn_0 nivel_general 10 30 omni_general
eh createscoreboard top_spawn_0 nivel_general 10 30 gold
eh createscoreboard top_spawn_1 cl_constructor 10 30 omni_constructor
eh createscoreboard top_spawn_1 cl_constructor 10 30 gold
eh createscoreboard top_spawn_2 cl_luchador 10 30 omni_luchador
eh createscoreboard top_spawn_2 cl_luchador 10 30 gold
eh createscoreboard top_spawn_3 cl_roleador 10 30 omni_roleador
eh createscoreboard top_spawn_3 cl_roleador 10 30 gold
eh createscoreboard top_spawn_4 cl_tecnico 10 30 omni_tecnico
eh createscoreboard top_spawn_4 cl_tecnico 10 30 gold
eh createscoreboard top_spawn_5 cl_casual 10 30 omni_casual
eh createscoreboard top_spawn_5 cl_casual 10 30 gold
eh createscoreboard top_spawn_6 cl_terreneitor 10 30 omni_terreneitor
eh createscoreboard top_spawn_6 cl_terreneitor 10 30 gold
eh movevertical top_spawn_1 up 100
eh movevertical top_spawn_2 up 100
eh movevertical top_spawn_3 up 100
eh movevertical top_spawn_4 up 100
eh movevertical top_spawn_5 up 100
eh movevertical top_spawn_6 up 100
scoreboard players set #slot top_slot 0
scoreboard players set #top_timer hcfg 0
