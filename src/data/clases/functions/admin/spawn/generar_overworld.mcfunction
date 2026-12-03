scoreboard players set @s spawn_skipped 0
scoreboard players set @s action_ok 0
fill ~-23 ~-1 ~-23 ~23 ~-1 ~23 minecraft:stone_bricks replace minecraft:air
execute if block ^0 ^-1 ^0 minecraft:stone_bricks run setblock ^0 ^-1 ^0 minecraft:sea_lantern replace
execute if block ^0 ^-1 ^1 minecraft:stone_bricks run setblock ^0 ^-1 ^1 minecraft:polished_andesite replace
execute if block ^0 ^-1 ^-1 minecraft:stone_bricks run setblock ^0 ^-1 ^-1 minecraft:polished_andesite replace
execute if block ^1 ^-1 ^0 minecraft:stone_bricks run setblock ^1 ^-1 ^0 minecraft:polished_andesite replace
execute if block ^-1 ^-1 ^0 minecraft:stone_bricks run setblock ^-1 ^-1 ^0 minecraft:polished_andesite replace
setworldspawn ~ ~ ~
kill @e[type=minecraft:marker,tag=clases_spawn_marker]
summon minecraft:marker ~ ~ ~ {Tags:["clases_spawn_marker"]}
kill @e[type=minecraft:interaction,tag=clases_spawn_rtp]
kill @e[type=minecraft:text_display,tag=clases_spawn_label]
summon minecraft:text_display ^0 ^2 ^3 {text:'{"text":"Cofre inicial: recompensas personales Lootr","color":"gold","bold":true}',billboard:"center",alignment:"center",Tags:["clases_spawn_label"]}
execute if block ^3 ^ ^3 minecraft:air run setblock ^3 ^ ^3 minecraft:gold_block
summon minecraft:interaction ^3 ^1 ^3 {width:1.0f,height:1.0f,response:1b,Tags:["clases_spawn_rtp"]}
summon minecraft:text_display ^3 ^2 ^3 {text:'{"text":"Teletransporte aleatorio","color":"aqua","bold":true}',billboard:"center",alignment:"center",Tags:["clases_spawn_label"]}
summon minecraft:text_display ^0 ^3 ^12 {text:'{"text":"Cofres de subclase — acceso personal","color":"yellow","bold":true}',billboard:"center",alignment:"center",Tags:["clases_spawn_label"]}
execute unless block ^-5 ^ ^7 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-5 ^ ^7 minecraft:air store success score @s action_ok run setblock ^-5 ^ ^7 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-5 ^ ^7 {LootTable:"clases:lootr/minero",CustomName:'{"text":"Minero","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-3 ^ ^7 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-3 ^ ^7 minecraft:air store success score @s action_ok run setblock ^-3 ^ ^7 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-3 ^ ^7 {LootTable:"clases:lootr/decorador",CustomName:'{"text":"Decorador","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-1 ^ ^7 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-1 ^ ^7 minecraft:air store success score @s action_ok run setblock ^-1 ^ ^7 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-1 ^ ^7 {LootTable:"clases:lootr/builder",CustomName:'{"text":"Builder","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^1 ^ ^7 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^1 ^ ^7 minecraft:air store success score @s action_ok run setblock ^1 ^ ^7 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^1 ^ ^7 {LootTable:"clases:lootr/paisajista",CustomName:'{"text":"Paisajista","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^3 ^ ^7 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^3 ^ ^7 minecraft:air store success score @s action_ok run setblock ^3 ^ ^7 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^3 ^ ^7 {LootTable:"clases:lootr/arquitecto_medieval",CustomName:'{"text":"Arquitecto Medieval","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^5 ^ ^7 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^5 ^ ^7 minecraft:air store success score @s action_ok run setblock ^5 ^ ^7 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^5 ^ ^7 {LootTable:"clases:lootr/ingeniero_civil",CustomName:'{"text":"Ingeniero Civil","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-5 ^ ^9 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-5 ^ ^9 minecraft:air store success score @s action_ok run setblock ^-5 ^ ^9 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-5 ^ ^9 {LootTable:"clases:lootr/aplanador",CustomName:'{"text":"Aplanador","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-3 ^ ^9 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-3 ^ ^9 minecraft:air store success score @s action_ok run setblock ^-3 ^ ^9 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-3 ^ ^9 {LootTable:"clases:lootr/espeleologo",CustomName:'{"text":"Espeleologo","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-1 ^ ^9 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-1 ^ ^9 minecraft:air store success score @s action_ok run setblock ^-1 ^ ^9 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-1 ^ ^9 {LootTable:"clases:lootr/naviero",CustomName:'{"text":"Naviero","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^1 ^ ^9 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^1 ^ ^9 minecraft:air store success score @s action_ok run setblock ^1 ^ ^9 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^1 ^ ^9 {LootTable:"clases:lootr/escultor",CustomName:'{"text":"Escultor","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^3 ^ ^9 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^3 ^ ^9 minecraft:air store success score @s action_ok run setblock ^3 ^ ^9 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^3 ^ ^9 {LootTable:"clases:lootr/pvp",CustomName:'{"text":"Pvp","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^5 ^ ^9 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^5 ^ ^9 minecraft:air store success score @s action_ok run setblock ^5 ^ ^9 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^5 ^ ^9 {LootTable:"clases:lootr/pve",CustomName:'{"text":"Pve","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-5 ^ ^11 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-5 ^ ^11 minecraft:air store success score @s action_ok run setblock ^-5 ^ ^11 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-5 ^ ^11 {LootTable:"clases:lootr/tanque",CustomName:'{"text":"Tanque","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-3 ^ ^11 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-3 ^ ^11 minecraft:air store success score @s action_ok run setblock ^-3 ^ ^11 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-3 ^ ^11 {LootTable:"clases:lootr/healer",CustomName:'{"text":"Healer","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-1 ^ ^11 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-1 ^ ^11 minecraft:air store success score @s action_ok run setblock ^-1 ^ ^11 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-1 ^ ^11 {LootTable:"clases:lootr/arquero",CustomName:'{"text":"Arquero","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^1 ^ ^11 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^1 ^ ^11 minecraft:air store success score @s action_ok run setblock ^1 ^ ^11 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^1 ^ ^11 {LootTable:"clases:lootr/mago_batalla",CustomName:'{"text":"Mago Batalla","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^3 ^ ^11 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^3 ^ ^11 minecraft:air store success score @s action_ok run setblock ^3 ^ ^11 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^3 ^ ^11 {LootTable:"clases:lootr/asesino",CustomName:'{"text":"Asesino","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^5 ^ ^11 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^5 ^ ^11 minecraft:air store success score @s action_ok run setblock ^5 ^ ^11 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^5 ^ ^11 {LootTable:"clases:lootr/domador",CustomName:'{"text":"Domador","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-5 ^ ^13 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-5 ^ ^13 minecraft:air store success score @s action_ok run setblock ^-5 ^ ^13 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-5 ^ ^13 {LootTable:"clases:lootr/cazador_jefes",CustomName:'{"text":"Cazador Jefes","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-3 ^ ^13 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-3 ^ ^13 minecraft:air store success score @s action_ok run setblock ^-3 ^ ^13 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-3 ^ ^13 {LootTable:"clases:lootr/comandante",CustomName:'{"text":"Comandante","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-1 ^ ^13 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-1 ^ ^13 minecraft:air store success score @s action_ok run setblock ^-1 ^ ^13 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-1 ^ ^13 {LootTable:"clases:lootr/herrero",CustomName:'{"text":"Herrero","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^1 ^ ^13 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^1 ^ ^13 minecraft:air store success score @s action_ok run setblock ^1 ^ ^13 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^1 ^ ^13 {LootTable:"clases:lootr/lore_builder",CustomName:'{"text":"Lore Builder","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^3 ^ ^13 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^3 ^ ^13 minecraft:air store success score @s action_ok run setblock ^3 ^ ^13 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^3 ^ ^13 {LootTable:"clases:lootr/roleplayer",CustomName:'{"text":"Roleplayer","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^5 ^ ^13 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^5 ^ ^13 minecraft:air store success score @s action_ok run setblock ^5 ^ ^13 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^5 ^ ^13 {LootTable:"clases:lootr/storyteller",CustomName:'{"text":"Storyteller","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-5 ^ ^15 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-5 ^ ^15 minecraft:air store success score @s action_ok run setblock ^-5 ^ ^15 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-5 ^ ^15 {LootTable:"clases:lootr/bardo",CustomName:'{"text":"Bardo","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-3 ^ ^15 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-3 ^ ^15 minecraft:air store success score @s action_ok run setblock ^-3 ^ ^15 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-3 ^ ^15 {LootTable:"clases:lootr/cronista",CustomName:'{"text":"Cronista","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-1 ^ ^15 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-1 ^ ^15 minecraft:air store success score @s action_ok run setblock ^-1 ^ ^15 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-1 ^ ^15 {LootTable:"clases:lootr/mercader",CustomName:'{"text":"Mercader","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^1 ^ ^15 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^1 ^ ^15 minecraft:air store success score @s action_ok run setblock ^1 ^ ^15 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^1 ^ ^15 {LootTable:"clases:lootr/lider_faccion",CustomName:'{"text":"Lider Faccion","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^3 ^ ^15 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^3 ^ ^15 minecraft:air store success score @s action_ok run setblock ^3 ^ ^15 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^3 ^ ^15 {LootTable:"clases:lootr/investigador",CustomName:'{"text":"Investigador","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^5 ^ ^15 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^5 ^ ^15 minecraft:air store success score @s action_ok run setblock ^5 ^ ^15 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^5 ^ ^15 {LootTable:"clases:lootr/game_master",CustomName:'{"text":"Game Master","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-5 ^ ^17 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-5 ^ ^17 minecraft:air store success score @s action_ok run setblock ^-5 ^ ^17 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-5 ^ ^17 {LootTable:"clases:lootr/cartografo",CustomName:'{"text":"Cartografo","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-3 ^ ^17 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-3 ^ ^17 minecraft:air store success score @s action_ok run setblock ^-3 ^ ^17 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-3 ^ ^17 {LootTable:"clases:lootr/farmer",CustomName:'{"text":"Farmer","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-1 ^ ^17 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-1 ^ ^17 minecraft:air store success score @s action_ok run setblock ^-1 ^ ^17 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-1 ^ ^17 {LootTable:"clases:lootr/machinery",CustomName:'{"text":"Machinery","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^1 ^ ^17 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^1 ^ ^17 minecraft:air store success score @s action_ok run setblock ^1 ^ ^17 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^1 ^ ^17 {LootTable:"clases:lootr/organizer",CustomName:'{"text":"Organizer","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^3 ^ ^17 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^3 ^ ^17 minecraft:air store success score @s action_ok run setblock ^3 ^ ^17 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^3 ^ ^17 {LootTable:"clases:lootr/cocinero",CustomName:'{"text":"Cocinero","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^5 ^ ^17 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^5 ^ ^17 minecraft:air store success score @s action_ok run setblock ^5 ^ ^17 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^5 ^ ^17 {LootTable:"clases:lootr/botanico",CustomName:'{"text":"Botanico","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-5 ^ ^19 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-5 ^ ^19 minecraft:air store success score @s action_ok run setblock ^-5 ^ ^19 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-5 ^ ^19 {LootTable:"clases:lootr/encantador",CustomName:'{"text":"Encantador","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-3 ^ ^19 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-3 ^ ^19 minecraft:air store success score @s action_ok run setblock ^-3 ^ ^19 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-3 ^ ^19 {LootTable:"clases:lootr/logistico",CustomName:'{"text":"Logistico","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^-1 ^ ^19 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^-1 ^ ^19 minecraft:air store success score @s action_ok run setblock ^-1 ^ ^19 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^-1 ^ ^19 {LootTable:"clases:lootr/alquimista",CustomName:'{"text":"Alquimista","color":"aqua"}'}
scoreboard players set @s action_ok 0
execute unless block ^0 ^ ^3 minecraft:air run scoreboard players add @s spawn_skipped 1
execute if block ^0 ^ ^3 minecraft:air store success score @s action_ok run setblock ^0 ^ ^3 lootr:lootr_chest replace
execute if score @s action_ok matches 1 run data merge block ^0 ^ ^3 {LootTable:"clases:lootr/inicio",CustomName:'{"text":"Caja inicial","color":"gold"}'}
tellraw @s {"text":"Spawn de clases generado en tu posición; se fijó allí el punto de aparición del mundo.","color":"green"}
execute if score @s spawn_skipped matches 1.. run tellraw @s [{"text":"Algunos cofres no se colocaron porque sus posiciones estaban ocupadas. Bloques omitidos: ","color":"yellow"},{"score":{"name":"@s","objective":"spawn_skipped"},"color":"gold"}]
execute unless score @s action_ok matches 1 run tellraw @s {"text":"El cofre inicial no se colocó porque el espacio está ocupado; no se sobrescribió ningún bloque.","color":"yellow"}
function clases:admin/spawn/claim_public
