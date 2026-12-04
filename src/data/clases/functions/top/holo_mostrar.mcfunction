eh delete top_spawn
execute if score #slot top_slot matches 0 run eh createscoreboard top_spawn nivel_general 10 30 gold
execute if score #slot top_slot matches 1 run eh createscoreboard top_spawn cl_constructor 10 30 gold
execute if score #slot top_slot matches 2 run eh createscoreboard top_spawn cl_luchador 10 30 gold
execute if score #slot top_slot matches 3 run eh createscoreboard top_spawn cl_roleador 10 30 gold
execute if score #slot top_slot matches 4 run eh createscoreboard top_spawn cl_tecnico 10 30 gold
execute if score #slot top_slot matches 5 run eh createscoreboard top_spawn cl_casual 10 30 gold
execute if score #slot top_slot matches 6 run eh createscoreboard top_spawn cl_terreneitor 10 30 gold
