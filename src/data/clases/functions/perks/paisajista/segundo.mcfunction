scoreboard players remove @s[scores={cd_paisajista_2=1..}] cd_paisajista_2 1
scoreboard players remove @s[scores={cd_paisajista_3=1..}] cd_paisajista_3 1
scoreboard players remove @s[scores={cd_paisajista_4=1..}] cd_paisajista_4 1
scoreboard players remove @s[scores={cd_paisajista_6=1..}] cd_paisajista_6 1
scoreboard players remove @s[scores={cd_paisajista_7=1..}] cd_paisajista_7 1
scoreboard players remove @s[scores={cd_paisajista_8=1..}] cd_paisajista_8 1
scoreboard players remove @s[scores={cd_paisajista_10=1..}] cd_paisajista_10 1

# BEGIN generated percentage passives
execute if score @s sub_paisajista matches 1..4 unless score @s apx_f4a1f2766410 matches 11500 run execute if score @s apx_f4a1f2766410 matches 1.. run attribute @s puffish_attributes:axe_speed modifier remove a2a33d10-3371-5c8e-9e65-b11b082adaa0
execute if score @s sub_paisajista matches 1..4 unless score @s apx_f4a1f2766410 matches 11500 run execute store success score @s tmp run attribute @s puffish_attributes:axe_speed modifier add a2a33d10-3371-5c8e-9e65-b11b082adaa0 "clases_paisajista_0" 0.05 multiply_base
execute if score @s sub_paisajista matches 1..4 unless score @s apx_f4a1f2766410 matches 11500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_f4a1f2766410 11500
execute if score @s sub_paisajista matches 5..8 unless score @s apx_f4a1f2766410 matches 13000 run execute if score @s apx_f4a1f2766410 matches 1.. run attribute @s puffish_attributes:axe_speed modifier remove a2a33d10-3371-5c8e-9e65-b11b082adaa0
execute if score @s sub_paisajista matches 5..8 unless score @s apx_f4a1f2766410 matches 13000 run execute store success score @s tmp run attribute @s puffish_attributes:axe_speed modifier add a2a33d10-3371-5c8e-9e65-b11b082adaa0 "clases_paisajista_0" 0.1 multiply_base
execute if score @s sub_paisajista matches 5..8 unless score @s apx_f4a1f2766410 matches 13000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_f4a1f2766410 13000
execute if score @s sub_paisajista matches 9..9 unless score @s apx_f4a1f2766410 matches 14500 run execute if score @s apx_f4a1f2766410 matches 1.. run attribute @s puffish_attributes:axe_speed modifier remove a2a33d10-3371-5c8e-9e65-b11b082adaa0
execute if score @s sub_paisajista matches 9..9 unless score @s apx_f4a1f2766410 matches 14500 run execute store success score @s tmp run attribute @s puffish_attributes:axe_speed modifier add a2a33d10-3371-5c8e-9e65-b11b082adaa0 "clases_paisajista_0" 0.15 multiply_base
execute if score @s sub_paisajista matches 9..9 unless score @s apx_f4a1f2766410 matches 14500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_f4a1f2766410 14500
execute if score @s sub_paisajista matches 10..10 unless score @s apx_f4a1f2766410 matches 16000 run execute if score @s apx_f4a1f2766410 matches 1.. run attribute @s puffish_attributes:axe_speed modifier remove a2a33d10-3371-5c8e-9e65-b11b082adaa0
execute if score @s sub_paisajista matches 10..10 unless score @s apx_f4a1f2766410 matches 16000 run execute store success score @s tmp run attribute @s puffish_attributes:axe_speed modifier add a2a33d10-3371-5c8e-9e65-b11b082adaa0 "clases_paisajista_0" 0.2 multiply_base
execute if score @s sub_paisajista matches 10..10 unless score @s apx_f4a1f2766410 matches 16000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_f4a1f2766410 16000
execute unless score @s sub_paisajista matches 1.. if score @s apx_f4a1f2766410 matches 1.. run attribute @s puffish_attributes:axe_speed modifier remove a2a33d10-3371-5c8e-9e65-b11b082adaa0
execute unless score @s sub_paisajista matches 1.. run scoreboard players set @s apx_f4a1f2766410 0
execute if score @s sub_paisajista matches 5..8 unless score @s apx_2cf0a66bd1bd matches 12000 run execute if score @s apx_2cf0a66bd1bd matches 1.. run attribute @s puffish_attributes:fortune modifier remove a47bed76-5819-5a9f-8a23-754b39c63889
execute if score @s sub_paisajista matches 5..8 unless score @s apx_2cf0a66bd1bd matches 12000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add a47bed76-5819-5a9f-8a23-754b39c63889 "clases_paisajista_1" 0.1 multiply_base
execute if score @s sub_paisajista matches 5..8 unless score @s apx_2cf0a66bd1bd matches 12000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_2cf0a66bd1bd 12000
execute if score @s sub_paisajista matches 9..9 unless score @s apx_2cf0a66bd1bd matches 13500 run execute if score @s apx_2cf0a66bd1bd matches 1.. run attribute @s puffish_attributes:fortune modifier remove a47bed76-5819-5a9f-8a23-754b39c63889
execute if score @s sub_paisajista matches 9..9 unless score @s apx_2cf0a66bd1bd matches 13500 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add a47bed76-5819-5a9f-8a23-754b39c63889 "clases_paisajista_1" 0.15 multiply_base
execute if score @s sub_paisajista matches 9..9 unless score @s apx_2cf0a66bd1bd matches 13500 run execute if score @s tmp matches 1 run scoreboard players set @s apx_2cf0a66bd1bd 13500
execute if score @s sub_paisajista matches 10..10 unless score @s apx_2cf0a66bd1bd matches 15000 run execute if score @s apx_2cf0a66bd1bd matches 1.. run attribute @s puffish_attributes:fortune modifier remove a47bed76-5819-5a9f-8a23-754b39c63889
execute if score @s sub_paisajista matches 10..10 unless score @s apx_2cf0a66bd1bd matches 15000 run execute store success score @s tmp run attribute @s puffish_attributes:fortune modifier add a47bed76-5819-5a9f-8a23-754b39c63889 "clases_paisajista_1" 0.2 multiply_base
execute if score @s sub_paisajista matches 10..10 unless score @s apx_2cf0a66bd1bd matches 15000 run execute if score @s tmp matches 1 run scoreboard players set @s apx_2cf0a66bd1bd 15000
execute unless score @s sub_paisajista matches 5.. if score @s apx_2cf0a66bd1bd matches 1.. run attribute @s puffish_attributes:fortune modifier remove a47bed76-5819-5a9f-8a23-754b39c63889
execute unless score @s sub_paisajista matches 5.. run scoreboard players set @s apx_2cf0a66bd1bd 0
# END generated percentage passives
