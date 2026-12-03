scoreboard players set @s tmp4 0
scoreboard players set @s tmp5 1
execute store result score @s tmp3 run puffish_skills experience get @s clases:cl_terreneitor
execute if score @s cl_terreneitor matches 0 run scoreboard players set @s tmp4 96450
execute if score @s cl_terreneitor matches 1 run scoreboard players set @s tmp4 96300
execute if score @s cl_terreneitor matches 2 run scoreboard players set @s tmp4 96000
execute if score @s cl_terreneitor matches 3 run scoreboard players set @s tmp4 95550
execute if score @s cl_terreneitor matches 4 run scoreboard players set @s tmp4 94650
execute if score @s cl_terreneitor matches 5 run scoreboard players set @s tmp4 93150
execute if score @s cl_terreneitor matches 6 run scoreboard players set @s tmp4 90300
execute if score @s cl_terreneitor matches 7 run scoreboard players set @s tmp4 85200
execute if score @s cl_terreneitor matches 8 run scoreboard players set @s tmp4 76050
execute if score @s cl_terreneitor matches 9 run scoreboard players set @s tmp4 59550
execute if score @s cl_terreneitor matches 0..9 run scoreboard players set @s tmp5 1
execute if score @s cl_terreneitor matches 10 run scoreboard players set @s tmp4 654900
execute if score @s cl_terreneitor matches 11 run scoreboard players set @s tmp4 595350
execute if score @s cl_terreneitor matches 12 run scoreboard players set @s tmp4 535800
execute if score @s cl_terreneitor matches 13 run scoreboard players set @s tmp4 476250
execute if score @s cl_terreneitor matches 14 run scoreboard players set @s tmp4 416700
execute if score @s cl_terreneitor matches 15 run scoreboard players set @s tmp4 357150
execute if score @s cl_terreneitor matches 16 run scoreboard players set @s tmp4 297600
execute if score @s cl_terreneitor matches 17 run scoreboard players set @s tmp4 238050
execute if score @s cl_terreneitor matches 18 run scoreboard players set @s tmp4 178500
execute if score @s cl_terreneitor matches 19 run scoreboard players set @s tmp4 118950
execute if score @s cl_terreneitor matches 10..19 run scoreboard players set @s tmp5 2
execute if score @s cl_terreneitor matches 20 run scoreboard players set @s tmp4 1308600
execute if score @s cl_terreneitor matches 21 run scoreboard players set @s tmp4 1189650
execute if score @s cl_terreneitor matches 22 run scoreboard players set @s tmp4 1070700
execute if score @s cl_terreneitor matches 23 run scoreboard players set @s tmp4 951750
execute if score @s cl_terreneitor matches 24 run scoreboard players set @s tmp4 832800
execute if score @s cl_terreneitor matches 25 run scoreboard players set @s tmp4 713850
execute if score @s cl_terreneitor matches 26 run scoreboard players set @s tmp4 594900
execute if score @s cl_terreneitor matches 27 run scoreboard players set @s tmp4 475950
execute if score @s cl_terreneitor matches 28 run scoreboard players set @s tmp4 357000
execute if score @s cl_terreneitor matches 29 run scoreboard players set @s tmp4 238050
execute if score @s cl_terreneitor matches 20..29 run scoreboard players set @s tmp5 3
execute if score @s cl_terreneitor matches 30 run scoreboard players set @s tmp4 2618550
execute if score @s cl_terreneitor matches 31 run scoreboard players set @s tmp4 2380500
execute if score @s cl_terreneitor matches 32 run scoreboard players set @s tmp4 2142450
execute if score @s cl_terreneitor matches 33 run scoreboard players set @s tmp4 1904400
execute if score @s cl_terreneitor matches 34 run scoreboard players set @s tmp4 1666350
execute if score @s cl_terreneitor matches 35 run scoreboard players set @s tmp4 1428300
execute if score @s cl_terreneitor matches 36 run scoreboard players set @s tmp4 1190250
execute if score @s cl_terreneitor matches 37 run scoreboard players set @s tmp4 952200
execute if score @s cl_terreneitor matches 38 run scoreboard players set @s tmp4 714150
execute if score @s cl_terreneitor matches 39 run scoreboard players set @s tmp4 476100
execute if score @s cl_terreneitor matches 30..39 run scoreboard players set @s tmp5 4
execute if score @s cl_terreneitor matches 40.. run scoreboard players set @s tmp5 5
scoreboard players operation @s tmp4 -= @s tmp3
execute if score @s tmp4 matches ..-1 run scoreboard players set @s tmp4 0
tellraw @s [{"text": "Subclases elegidas: ", "color": "gray"}, {"score": {"name": "@s", "objective": "subs_n"}, "color": "yellow"}, {"text": " / ", "color": "gray"}, {"score": {"name": "@s", "objective": "tmp5"}, "color": "yellow"}]
execute if score @s cl_terreneitor matches 0..9 run tellraw @s [{"text": "Próxima subclase: nivel 10 de clase · XP restante: ", "color": "yellow"}, {"score": {"name": "@s", "objective": "tmp4"}, "color": "yellow"}]
execute if score @s cl_terreneitor matches 10..19 run tellraw @s [{"text": "Próxima subclase: nivel 20 de clase · XP restante: ", "color": "yellow"}, {"score": {"name": "@s", "objective": "tmp4"}, "color": "yellow"}]
execute if score @s cl_terreneitor matches 20..29 run tellraw @s [{"text": "Próxima subclase: nivel 30 de clase · XP restante: ", "color": "yellow"}, {"score": {"name": "@s", "objective": "tmp4"}, "color": "yellow"}]
execute if score @s cl_terreneitor matches 30..39 run tellraw @s [{"text": "Próxima subclase: nivel 40 de clase · XP restante: ", "color": "yellow"}, {"score": {"name": "@s", "objective": "tmp4"}, "color": "yellow"}]
execute if score @s cl_terreneitor matches 40.. run tellraw @s {"text": "Límite de subclases alcanzado (nivel 40).", "color": "yellow"}
