execute unless score @s nivel_general matches 10.. run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute unless score @s nivel_general matches 10.. run scoreboard players set @s mana_t 0
execute if score @s nivel_general matches 10..19 unless score @s mana_t matches 1 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 10..19 unless score @s mana_t matches 1 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 10 add
execute if score @s nivel_general matches 10..19 unless score @s mana_t matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 1
execute if score @s nivel_general matches 20..29 unless score @s mana_t matches 2 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 20..29 unless score @s mana_t matches 2 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 20 add
execute if score @s nivel_general matches 20..29 unless score @s mana_t matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 2
execute if score @s nivel_general matches 30..39 unless score @s mana_t matches 3 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 30..39 unless score @s mana_t matches 3 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 30 add
execute if score @s nivel_general matches 30..39 unless score @s mana_t matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 3
execute if score @s nivel_general matches 40..49 unless score @s mana_t matches 4 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 40..49 unless score @s mana_t matches 4 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 40 add
execute if score @s nivel_general matches 40..49 unless score @s mana_t matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 4
execute if score @s nivel_general matches 50..59 unless score @s mana_t matches 5 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 50..59 unless score @s mana_t matches 5 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 50 add
execute if score @s nivel_general matches 50..59 unless score @s mana_t matches 5 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 5
execute if score @s nivel_general matches 60..69 unless score @s mana_t matches 6 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 60..69 unless score @s mana_t matches 6 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 60 add
execute if score @s nivel_general matches 60..69 unless score @s mana_t matches 6 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 6
execute if score @s nivel_general matches 70..79 unless score @s mana_t matches 7 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 70..79 unless score @s mana_t matches 7 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 70 add
execute if score @s nivel_general matches 70..79 unless score @s mana_t matches 7 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 7
execute if score @s nivel_general matches 80..89 unless score @s mana_t matches 8 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 80..89 unless score @s mana_t matches 8 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 80 add
execute if score @s nivel_general matches 80..89 unless score @s mana_t matches 8 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 8
execute if score @s nivel_general matches 90..99 unless score @s mana_t matches 9 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 90..99 unless score @s mana_t matches 9 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 90 add
execute if score @s nivel_general matches 90..99 unless score @s mana_t matches 9 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 9
execute if score @s nivel_general matches 100..109 unless score @s mana_t matches 10 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 100..109 unless score @s mana_t matches 10 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 100 add
execute if score @s nivel_general matches 100..109 unless score @s mana_t matches 10 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 10
execute if score @s nivel_general matches 110..119 unless score @s mana_t matches 11 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 110..119 unless score @s mana_t matches 11 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 110 add
execute if score @s nivel_general matches 110..119 unless score @s mana_t matches 11 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 11
execute if score @s nivel_general matches 120..129 unless score @s mana_t matches 12 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 120..129 unless score @s mana_t matches 12 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 120 add
execute if score @s nivel_general matches 120..129 unless score @s mana_t matches 12 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 12
execute if score @s nivel_general matches 130..139 unless score @s mana_t matches 13 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 130..139 unless score @s mana_t matches 13 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 130 add
execute if score @s nivel_general matches 130..139 unless score @s mana_t matches 13 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 13
execute if score @s nivel_general matches 140..149 unless score @s mana_t matches 14 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 140..149 unless score @s mana_t matches 14 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 140 add
execute if score @s nivel_general matches 140..149 unless score @s mana_t matches 14 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 14
execute if score @s nivel_general matches 150..159 unless score @s mana_t matches 15 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 150..159 unless score @s mana_t matches 15 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 150 add
execute if score @s nivel_general matches 150..159 unless score @s mana_t matches 15 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 15
execute if score @s nivel_general matches 160..169 unless score @s mana_t matches 16 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 160..169 unless score @s mana_t matches 16 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 160 add
execute if score @s nivel_general matches 160..169 unless score @s mana_t matches 16 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 16
execute if score @s nivel_general matches 170..179 unless score @s mana_t matches 17 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 170..179 unless score @s mana_t matches 17 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 170 add
execute if score @s nivel_general matches 170..179 unless score @s mana_t matches 17 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 17
execute if score @s nivel_general matches 180..189 unless score @s mana_t matches 18 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 180..189 unless score @s mana_t matches 18 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 180 add
execute if score @s nivel_general matches 180..189 unless score @s mana_t matches 18 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 18
execute if score @s nivel_general matches 190..199 unless score @s mana_t matches 19 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 190..199 unless score @s mana_t matches 19 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 190 add
execute if score @s nivel_general matches 190..199 unless score @s mana_t matches 19 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 19
execute if score @s nivel_general matches 200..209 unless score @s mana_t matches 20 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 200..209 unless score @s mana_t matches 20 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 200 add
execute if score @s nivel_general matches 200..209 unless score @s mana_t matches 20 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 20
execute if score @s nivel_general matches 210..219 unless score @s mana_t matches 21 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 210..219 unless score @s mana_t matches 21 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 210 add
execute if score @s nivel_general matches 210..219 unless score @s mana_t matches 21 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 21
execute if score @s nivel_general matches 220..229 unless score @s mana_t matches 22 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 220..229 unless score @s mana_t matches 22 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 220 add
execute if score @s nivel_general matches 220..229 unless score @s mana_t matches 22 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 22
execute if score @s nivel_general matches 230..239 unless score @s mana_t matches 23 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 230..239 unless score @s mana_t matches 23 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 230 add
execute if score @s nivel_general matches 230..239 unless score @s mana_t matches 23 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 23
execute if score @s nivel_general matches 240..249 unless score @s mana_t matches 24 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 240..249 unless score @s mana_t matches 24 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 240 add
execute if score @s nivel_general matches 240..249 unless score @s mana_t matches 24 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 24
execute if score @s nivel_general matches 250..259 unless score @s mana_t matches 25 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 250..259 unless score @s mana_t matches 25 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 250 add
execute if score @s nivel_general matches 250..259 unless score @s mana_t matches 25 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 25
execute if score @s nivel_general matches 260..269 unless score @s mana_t matches 26 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 260..269 unless score @s mana_t matches 26 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 260 add
execute if score @s nivel_general matches 260..269 unless score @s mana_t matches 26 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 26
execute if score @s nivel_general matches 270..279 unless score @s mana_t matches 27 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 270..279 unless score @s mana_t matches 27 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 270 add
execute if score @s nivel_general matches 270..279 unless score @s mana_t matches 27 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 27
execute if score @s nivel_general matches 280..289 unless score @s mana_t matches 28 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 280..289 unless score @s mana_t matches 28 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 280 add
execute if score @s nivel_general matches 280..289 unless score @s mana_t matches 28 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 28
execute if score @s nivel_general matches 290..299 unless score @s mana_t matches 29 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 290..299 unless score @s mana_t matches 29 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 290 add
execute if score @s nivel_general matches 290..299 unless score @s mana_t matches 29 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 29
execute if score @s nivel_general matches 300..309 unless score @s mana_t matches 30 run attribute @s irons_spellbooks:max_mana modifier remove 6d0a0001-0000-4000-8000-00000000000a
execute if score @s nivel_general matches 300..309 unless score @s mana_t matches 30 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 6d0a0001-0000-4000-8000-00000000000a "clases_mana" 300 add
execute if score @s nivel_general matches 300..309 unless score @s mana_t matches 30 run execute if score @s tmp matches 1 run scoreboard players set @s mana_t 30
