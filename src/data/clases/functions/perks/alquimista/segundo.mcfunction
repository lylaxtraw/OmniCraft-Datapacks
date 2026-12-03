scoreboard players remove @s[scores={cd_alquimista_1=1..}] cd_alquimista_1 1
scoreboard players remove @s[scores={cd_alquimista_3=1..}] cd_alquimista_3 1
scoreboard players remove @s[scores={cd_alquimista_4=1..}] cd_alquimista_4 1
scoreboard players remove @s[scores={cd_alquimista_6=1..}] cd_alquimista_6 1
scoreboard players remove @s[scores={cd_alquimista_7=1..}] cd_alquimista_7 1
scoreboard players remove @s[scores={cd_alquimista_8=1..}] cd_alquimista_8 1
scoreboard players remove @s[scores={cd_alquimista_10=1..}] cd_alquimista_10 1

# BEGIN generated percentage passives
execute if score @s sub_alquimista matches 2..4 unless score @s apx_24cd50ad721c matches 11500 run execute if score @s apx_24cd50ad721c matches 1.. run attribute @s puffish_attributes:fortune modifier remove c5db66bb-ef6b-5851-adb4-659d0f617c7e
execute if score @s sub_alquimista matches 2..4 unless score @s apx_24cd50ad721c matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add c5db66bb-ef6b-5851-adb4-659d0f617c7e "clases_alquimista_0" 0.05 multiply_base
execute if score @s sub_alquimista matches 2..4 unless score @s apx_24cd50ad721c matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_24cd50ad721c 11500
execute if score @s sub_alquimista matches 5..8 unless score @s apx_24cd50ad721c matches 13000 run execute if score @s apx_24cd50ad721c matches 1.. run attribute @s puffish_attributes:fortune modifier remove c5db66bb-ef6b-5851-adb4-659d0f617c7e
execute if score @s sub_alquimista matches 5..8 unless score @s apx_24cd50ad721c matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add c5db66bb-ef6b-5851-adb4-659d0f617c7e "clases_alquimista_0" 0.1 multiply_base
execute if score @s sub_alquimista matches 5..8 unless score @s apx_24cd50ad721c matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_24cd50ad721c 13000
execute if score @s sub_alquimista matches 9..9 unless score @s apx_24cd50ad721c matches 14500 run execute if score @s apx_24cd50ad721c matches 1.. run attribute @s puffish_attributes:fortune modifier remove c5db66bb-ef6b-5851-adb4-659d0f617c7e
execute if score @s sub_alquimista matches 9..9 unless score @s apx_24cd50ad721c matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add c5db66bb-ef6b-5851-adb4-659d0f617c7e "clases_alquimista_0" 0.15 multiply_base
execute if score @s sub_alquimista matches 9..9 unless score @s apx_24cd50ad721c matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_24cd50ad721c 14500
execute if score @s sub_alquimista matches 10..10 unless score @s apx_24cd50ad721c matches 16000 run execute if score @s apx_24cd50ad721c matches 1.. run attribute @s puffish_attributes:fortune modifier remove c5db66bb-ef6b-5851-adb4-659d0f617c7e
execute if score @s sub_alquimista matches 10..10 unless score @s apx_24cd50ad721c matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add c5db66bb-ef6b-5851-adb4-659d0f617c7e "clases_alquimista_0" 0.2 multiply_base
execute if score @s sub_alquimista matches 10..10 unless score @s apx_24cd50ad721c matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_24cd50ad721c 16000
execute unless score @s sub_alquimista matches 2.. if score @s apx_24cd50ad721c matches 1.. run attribute @s puffish_attributes:fortune modifier remove c5db66bb-ef6b-5851-adb4-659d0f617c7e
execute unless score @s sub_alquimista matches 2.. run scoreboard players set @s apx_24cd50ad721c 0
execute if score @s sub_alquimista matches 9..10 unless score @s apx_f45da9552cd3 matches 11500 run execute if score @s apx_f45da9552cd3 matches 1.. run attribute @s puffish_attributes:healing modifier remove 922cbb3f-4d01-5323-bb9a-80998bb0561c
execute if score @s sub_alquimista matches 9..10 unless score @s apx_f45da9552cd3 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:healing modifier add 922cbb3f-4d01-5323-bb9a-80998bb0561c "clases_alquimista_1" 0.05 multiply_base
execute if score @s sub_alquimista matches 9..10 unless score @s apx_f45da9552cd3 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_f45da9552cd3 11500
execute unless score @s sub_alquimista matches 9.. if score @s apx_f45da9552cd3 matches 1.. run attribute @s puffish_attributes:healing modifier remove 922cbb3f-4d01-5323-bb9a-80998bb0561c
execute unless score @s sub_alquimista matches 9.. run scoreboard players set @s apx_f45da9552cd3 0
# END generated percentage passives
