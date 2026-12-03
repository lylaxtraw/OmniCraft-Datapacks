scoreboard players remove @s[scores={cd_organizer_1=1..}] cd_organizer_1 1
scoreboard players remove @s[scores={cd_organizer_2=1..}] cd_organizer_2 1
scoreboard players remove @s[scores={cd_organizer_5=1..}] cd_organizer_5 1
scoreboard players remove @s[scores={cd_organizer_6=1..}] cd_organizer_6 1
scoreboard players remove @s[scores={cd_organizer_7=1..}] cd_organizer_7 1
scoreboard players remove @s[scores={cd_organizer_8=1..}] cd_organizer_8 1
scoreboard players remove @s[scores={cd_organizer_10=1..}] cd_organizer_10 1

# BEGIN generated percentage passives
execute if score @s sub_organizer matches 3..3 unless score @s apx_fb82112f8936 matches 11500 run execute if score @s apx_fb82112f8936 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 77948bf5-4e35-56b2-b246-69ae3daeb545
execute if score @s sub_organizer matches 3..3 unless score @s apx_fb82112f8936 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 77948bf5-4e35-56b2-b246-69ae3daeb545 "clases_organizer_0" 0.05 multiply_base
execute if score @s sub_organizer matches 3..3 unless score @s apx_fb82112f8936 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_fb82112f8936 11500
execute if score @s sub_organizer matches 4..8 unless score @s apx_fb82112f8936 matches 13000 run execute if score @s apx_fb82112f8936 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 77948bf5-4e35-56b2-b246-69ae3daeb545
execute if score @s sub_organizer matches 4..8 unless score @s apx_fb82112f8936 matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 77948bf5-4e35-56b2-b246-69ae3daeb545 "clases_organizer_0" 0.1 multiply_base
execute if score @s sub_organizer matches 4..8 unless score @s apx_fb82112f8936 matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_fb82112f8936 13000
execute if score @s sub_organizer matches 9..9 unless score @s apx_fb82112f8936 matches 14500 run execute if score @s apx_fb82112f8936 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 77948bf5-4e35-56b2-b246-69ae3daeb545
execute if score @s sub_organizer matches 9..9 unless score @s apx_fb82112f8936 matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 77948bf5-4e35-56b2-b246-69ae3daeb545 "clases_organizer_0" 0.15 multiply_base
execute if score @s sub_organizer matches 9..9 unless score @s apx_fb82112f8936 matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_fb82112f8936 14500
execute if score @s sub_organizer matches 10..10 unless score @s apx_fb82112f8936 matches 16000 run execute if score @s apx_fb82112f8936 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 77948bf5-4e35-56b2-b246-69ae3daeb545
execute if score @s sub_organizer matches 10..10 unless score @s apx_fb82112f8936 matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add 77948bf5-4e35-56b2-b246-69ae3daeb545 "clases_organizer_0" 0.2 multiply_base
execute if score @s sub_organizer matches 10..10 unless score @s apx_fb82112f8936 matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_fb82112f8936 16000
execute unless score @s sub_organizer matches 3.. if score @s apx_fb82112f8936 matches 1.. run attribute @s puffish_attributes:fortune modifier remove 77948bf5-4e35-56b2-b246-69ae3daeb545
execute unless score @s sub_organizer matches 3.. run scoreboard players set @s apx_fb82112f8936 0
# END generated percentage passives
