scoreboard players operation @s casual_picks = @s cl_casual
scoreboard players operation @s casual_picks /= #10 tmp
execute if score @s casual_vida matches 1 unless score @s ap_casual_vida matches 1 run attribute @s minecraft:generic.max_health modifier remove 121c7cc9-1ca4-5944-afb0-bf8af8a289e5
execute if score @s casual_vida matches 1 unless score @s ap_casual_vida matches 1 run execute store success score @s tmp run attribute @s minecraft:generic.max_health modifier add 121c7cc9-1ca4-5944-afb0-bf8af8a289e5 "casual_vida" 2 add
execute if score @s casual_vida matches 1 unless score @s ap_casual_vida matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_vida 1
execute if score @s casual_vida matches 2 unless score @s ap_casual_vida matches 2 run attribute @s minecraft:generic.max_health modifier remove 121c7cc9-1ca4-5944-afb0-bf8af8a289e5
execute if score @s casual_vida matches 2 unless score @s ap_casual_vida matches 2 run execute store success score @s tmp run attribute @s minecraft:generic.max_health modifier add 121c7cc9-1ca4-5944-afb0-bf8af8a289e5 "casual_vida" 4 add
execute if score @s casual_vida matches 2 unless score @s ap_casual_vida matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_vida 2
execute if score @s casual_vida matches 3 unless score @s ap_casual_vida matches 3 run attribute @s minecraft:generic.max_health modifier remove 121c7cc9-1ca4-5944-afb0-bf8af8a289e5
execute if score @s casual_vida matches 3 unless score @s ap_casual_vida matches 3 run execute store success score @s tmp run attribute @s minecraft:generic.max_health modifier add 121c7cc9-1ca4-5944-afb0-bf8af8a289e5 "casual_vida" 6 add
execute if score @s casual_vida matches 3 unless score @s ap_casual_vida matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_vida 3
execute if score @s casual_vida matches 4 unless score @s ap_casual_vida matches 4 run attribute @s minecraft:generic.max_health modifier remove 121c7cc9-1ca4-5944-afb0-bf8af8a289e5
execute if score @s casual_vida matches 4 unless score @s ap_casual_vida matches 4 run execute store success score @s tmp run attribute @s minecraft:generic.max_health modifier add 121c7cc9-1ca4-5944-afb0-bf8af8a289e5 "casual_vida" 8 add
execute if score @s casual_vida matches 4 unless score @s ap_casual_vida matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_vida 4
execute unless score @s casual_vida matches 1.. run attribute @s minecraft:generic.max_health modifier remove 121c7cc9-1ca4-5944-afb0-bf8af8a289e5
execute unless score @s casual_vida matches 1.. run scoreboard players set @s ap_casual_vida 0
execute if score @s casual_danio matches 1 unless score @s ap_casual_danio matches 1 run attribute @s minecraft:generic.attack_damage modifier remove 490e54ca-ddfe-5233-8430-e357ecd81d42
execute if score @s casual_danio matches 1 unless score @s ap_casual_danio matches 1 run execute store success score @s tmp run attribute @s minecraft:generic.attack_damage modifier add 490e54ca-ddfe-5233-8430-e357ecd81d42 "casual_danio" 0.01 multiply_base
execute if score @s casual_danio matches 1 unless score @s ap_casual_danio matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_danio 1
execute if score @s casual_danio matches 2 unless score @s ap_casual_danio matches 2 run attribute @s minecraft:generic.attack_damage modifier remove 490e54ca-ddfe-5233-8430-e357ecd81d42
execute if score @s casual_danio matches 2 unless score @s ap_casual_danio matches 2 run execute store success score @s tmp run attribute @s minecraft:generic.attack_damage modifier add 490e54ca-ddfe-5233-8430-e357ecd81d42 "casual_danio" 0.02 multiply_base
execute if score @s casual_danio matches 2 unless score @s ap_casual_danio matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_danio 2
execute if score @s casual_danio matches 3 unless score @s ap_casual_danio matches 3 run attribute @s minecraft:generic.attack_damage modifier remove 490e54ca-ddfe-5233-8430-e357ecd81d42
execute if score @s casual_danio matches 3 unless score @s ap_casual_danio matches 3 run execute store success score @s tmp run attribute @s minecraft:generic.attack_damage modifier add 490e54ca-ddfe-5233-8430-e357ecd81d42 "casual_danio" 0.03 multiply_base
execute if score @s casual_danio matches 3 unless score @s ap_casual_danio matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_danio 3
execute if score @s casual_danio matches 4 unless score @s ap_casual_danio matches 4 run attribute @s minecraft:generic.attack_damage modifier remove 490e54ca-ddfe-5233-8430-e357ecd81d42
execute if score @s casual_danio matches 4 unless score @s ap_casual_danio matches 4 run execute store success score @s tmp run attribute @s minecraft:generic.attack_damage modifier add 490e54ca-ddfe-5233-8430-e357ecd81d42 "casual_danio" 0.04 multiply_base
execute if score @s casual_danio matches 4 unless score @s ap_casual_danio matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_danio 4
execute unless score @s casual_danio matches 1.. run attribute @s minecraft:generic.attack_damage modifier remove 490e54ca-ddfe-5233-8430-e357ecd81d42
execute unless score @s casual_danio matches 1.. run scoreboard players set @s ap_casual_danio 0
execute if score @s casual_velocidad matches 1 unless score @s ap_casual_velocidad matches 1 run attribute @s minecraft:generic.movement_speed modifier remove c9802bb6-f68f-5a28-9762-2198356fa469
execute if score @s casual_velocidad matches 1 unless score @s ap_casual_velocidad matches 1 run execute store success score @s tmp run attribute @s minecraft:generic.movement_speed modifier add c9802bb6-f68f-5a28-9762-2198356fa469 "casual_velocidad" 0.01 multiply_base
execute if score @s casual_velocidad matches 1 unless score @s ap_casual_velocidad matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_velocidad 1
execute if score @s casual_velocidad matches 2 unless score @s ap_casual_velocidad matches 2 run attribute @s minecraft:generic.movement_speed modifier remove c9802bb6-f68f-5a28-9762-2198356fa469
execute if score @s casual_velocidad matches 2 unless score @s ap_casual_velocidad matches 2 run execute store success score @s tmp run attribute @s minecraft:generic.movement_speed modifier add c9802bb6-f68f-5a28-9762-2198356fa469 "casual_velocidad" 0.02 multiply_base
execute if score @s casual_velocidad matches 2 unless score @s ap_casual_velocidad matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_velocidad 2
execute if score @s casual_velocidad matches 3 unless score @s ap_casual_velocidad matches 3 run attribute @s minecraft:generic.movement_speed modifier remove c9802bb6-f68f-5a28-9762-2198356fa469
execute if score @s casual_velocidad matches 3 unless score @s ap_casual_velocidad matches 3 run execute store success score @s tmp run attribute @s minecraft:generic.movement_speed modifier add c9802bb6-f68f-5a28-9762-2198356fa469 "casual_velocidad" 0.03 multiply_base
execute if score @s casual_velocidad matches 3 unless score @s ap_casual_velocidad matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_velocidad 3
execute if score @s casual_velocidad matches 4 unless score @s ap_casual_velocidad matches 4 run attribute @s minecraft:generic.movement_speed modifier remove c9802bb6-f68f-5a28-9762-2198356fa469
execute if score @s casual_velocidad matches 4 unless score @s ap_casual_velocidad matches 4 run execute store success score @s tmp run attribute @s minecraft:generic.movement_speed modifier add c9802bb6-f68f-5a28-9762-2198356fa469 "casual_velocidad" 0.04 multiply_base
execute if score @s casual_velocidad matches 4 unless score @s ap_casual_velocidad matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_velocidad 4
execute unless score @s casual_velocidad matches 1.. run attribute @s minecraft:generic.movement_speed modifier remove c9802bb6-f68f-5a28-9762-2198356fa469
execute unless score @s casual_velocidad matches 1.. run scoreboard players set @s ap_casual_velocidad 0
execute if score @s casual_xp matches 1 unless score @s ap_casual_xp matches 1 run attribute @s puffish_attributes:experience modifier remove 805bb7fa-4976-5c2f-a030-3dd51235df25
execute if score @s casual_xp matches 1 unless score @s ap_casual_xp matches 1 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add 805bb7fa-4976-5c2f-a030-3dd51235df25 "casual_xp" 0.01 multiply_base
execute if score @s casual_xp matches 1 unless score @s ap_casual_xp matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_xp 1
execute if score @s casual_xp matches 2 unless score @s ap_casual_xp matches 2 run attribute @s puffish_attributes:experience modifier remove 805bb7fa-4976-5c2f-a030-3dd51235df25
execute if score @s casual_xp matches 2 unless score @s ap_casual_xp matches 2 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add 805bb7fa-4976-5c2f-a030-3dd51235df25 "casual_xp" 0.02 multiply_base
execute if score @s casual_xp matches 2 unless score @s ap_casual_xp matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_xp 2
execute if score @s casual_xp matches 3 unless score @s ap_casual_xp matches 3 run attribute @s puffish_attributes:experience modifier remove 805bb7fa-4976-5c2f-a030-3dd51235df25
execute if score @s casual_xp matches 3 unless score @s ap_casual_xp matches 3 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add 805bb7fa-4976-5c2f-a030-3dd51235df25 "casual_xp" 0.03 multiply_base
execute if score @s casual_xp matches 3 unless score @s ap_casual_xp matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_xp 3
execute if score @s casual_xp matches 4 unless score @s ap_casual_xp matches 4 run attribute @s puffish_attributes:experience modifier remove 805bb7fa-4976-5c2f-a030-3dd51235df25
execute if score @s casual_xp matches 4 unless score @s ap_casual_xp matches 4 run execute store success score @s tmp run attribute @s puffish_attributes:experience modifier add 805bb7fa-4976-5c2f-a030-3dd51235df25 "casual_xp" 0.04 multiply_base
execute if score @s casual_xp matches 4 unless score @s ap_casual_xp matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_casual_xp 4
execute unless score @s casual_xp matches 1.. run attribute @s puffish_attributes:experience modifier remove 805bb7fa-4976-5c2f-a030-3dd51235df25
execute unless score @s casual_xp matches 1.. run scoreboard players set @s ap_casual_xp 0
