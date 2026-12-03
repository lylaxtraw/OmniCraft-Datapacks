scoreboard players remove @s[scores={cd_pvp_2=1..}] cd_pvp_2 1
scoreboard players remove @s[scores={cd_pvp_3=1..}] cd_pvp_3 1
scoreboard players remove @s[scores={cd_pvp_4=1..}] cd_pvp_4 1
scoreboard players remove @s[scores={cd_pvp_5=1..}] cd_pvp_5 1
scoreboard players remove @s[scores={cd_pvp_7=1..}] cd_pvp_7 1
scoreboard players remove @s[scores={cd_pvp_9=1..}] cd_pvp_9 1
scoreboard players remove @s[scores={cd_pvp_10=1..}] cd_pvp_10 1
execute if score @s sub_pvp matches 1..5 unless score @s ap_pvp_0 matches 1 run attribute @s minecraft:generic.attack_damage modifier remove dd919f91-0299-5d96-a708-d2e1ced0628e
execute if score @s sub_pvp matches 1..5 unless score @s ap_pvp_0 matches 1 run execute store success score @s tmp run attribute @s minecraft:generic.attack_damage modifier add dd919f91-0299-5d96-a708-d2e1ced0628e "clases_pvp" 0.05 multiply_base
execute if score @s sub_pvp matches 1..5 unless score @s ap_pvp_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_pvp_0 1
execute if score @s sub_pvp matches 6..7 unless score @s ap_pvp_0 matches 2 run attribute @s minecraft:generic.attack_damage modifier remove dd919f91-0299-5d96-a708-d2e1ced0628e
execute if score @s sub_pvp matches 6..7 unless score @s ap_pvp_0 matches 2 run execute store success score @s tmp run attribute @s minecraft:generic.attack_damage modifier add dd919f91-0299-5d96-a708-d2e1ced0628e "clases_pvp" 0.1 multiply_base
execute if score @s sub_pvp matches 6..7 unless score @s ap_pvp_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_pvp_0 2
execute if score @s sub_pvp matches 8..9 unless score @s ap_pvp_0 matches 3 run attribute @s minecraft:generic.attack_damage modifier remove dd919f91-0299-5d96-a708-d2e1ced0628e
execute if score @s sub_pvp matches 8..9 unless score @s ap_pvp_0 matches 3 run execute store success score @s tmp run attribute @s minecraft:generic.attack_damage modifier add dd919f91-0299-5d96-a708-d2e1ced0628e "clases_pvp" 0.15 multiply_base
execute if score @s sub_pvp matches 8..9 unless score @s ap_pvp_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_pvp_0 3
execute if score @s sub_pvp matches 10.. unless score @s ap_pvp_0 matches 4 run attribute @s minecraft:generic.attack_damage modifier remove dd919f91-0299-5d96-a708-d2e1ced0628e
execute if score @s sub_pvp matches 10.. unless score @s ap_pvp_0 matches 4 run execute store success score @s tmp run attribute @s minecraft:generic.attack_damage modifier add dd919f91-0299-5d96-a708-d2e1ced0628e "clases_pvp" 0.2 multiply_base
execute if score @s sub_pvp matches 10.. unless score @s ap_pvp_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_pvp_0 4
execute if score @s sub_pvp matches 8.. unless score @s ap_pvp_1 matches 1 run attribute @s minecraft:generic.attack_speed modifier remove 1a1f12c6-a773-5813-b931-a7eb59e9ceb9
execute if score @s sub_pvp matches 8.. unless score @s ap_pvp_1 matches 1 run execute store success score @s tmp run attribute @s minecraft:generic.attack_speed modifier add 1a1f12c6-a773-5813-b931-a7eb59e9ceb9 "clases_pvp" 0.05 multiply_base
execute if score @s sub_pvp matches 8.. unless score @s ap_pvp_1 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_pvp_1 1
