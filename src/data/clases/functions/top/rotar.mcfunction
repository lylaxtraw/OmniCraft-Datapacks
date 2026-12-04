scoreboard players set #top_timer hcfg 0
scoreboard players add #slot top_slot 1
execute if score #slot top_slot matches 7.. run scoreboard players set #slot top_slot 0
execute if score #slot top_slot matches 0 run eh movevertical top_spawn_6 up 100
execute if score #slot top_slot matches 0 run eh movevertical top_spawn_0 down 100
execute if score #slot top_slot matches 1 run eh movevertical top_spawn_0 up 100
execute if score #slot top_slot matches 1 run eh movevertical top_spawn_1 down 100
execute if score #slot top_slot matches 2 run eh movevertical top_spawn_1 up 100
execute if score #slot top_slot matches 2 run eh movevertical top_spawn_2 down 100
execute if score #slot top_slot matches 3 run eh movevertical top_spawn_2 up 100
execute if score #slot top_slot matches 3 run eh movevertical top_spawn_3 down 100
execute if score #slot top_slot matches 4 run eh movevertical top_spawn_3 up 100
execute if score #slot top_slot matches 4 run eh movevertical top_spawn_4 down 100
execute if score #slot top_slot matches 5 run eh movevertical top_spawn_4 up 100
execute if score #slot top_slot matches 5 run eh movevertical top_spawn_5 down 100
execute if score #slot top_slot matches 6 run eh movevertical top_spawn_5 up 100
execute if score #slot top_slot matches 6 run eh movevertical top_spawn_6 down 100
