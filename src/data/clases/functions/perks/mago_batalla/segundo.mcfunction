scoreboard players remove @s[scores={cd_mago_batalla_1=1..}] cd_mago_batalla_1 1
scoreboard players remove @s[scores={cd_mago_batalla_2=1..}] cd_mago_batalla_2 1
scoreboard players remove @s[scores={cd_mago_batalla_5=1..}] cd_mago_batalla_5 1
scoreboard players remove @s[scores={cd_mago_batalla_6=1..}] cd_mago_batalla_6 1
scoreboard players remove @s[scores={cd_mago_batalla_7=1..}] cd_mago_batalla_7 1
scoreboard players remove @s[scores={cd_mago_batalla_8=1..}] cd_mago_batalla_8 1
scoreboard players remove @s[scores={cd_mago_batalla_10=1..}] cd_mago_batalla_10 1
execute if score @s sub_mago_batalla matches 3..3 unless score @s ap_mago_batalla_0 matches 1 run attribute @s irons_spellbooks:max_mana modifier remove 4827ff55-9b4a-5532-9a79-6afb6103be6f
execute if score @s sub_mago_batalla matches 3..3 unless score @s ap_mago_batalla_0 matches 1 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 4827ff55-9b4a-5532-9a79-6afb6103be6f "clases_mago_batalla" 0.05 multiply_base
execute if score @s sub_mago_batalla matches 3..3 unless score @s ap_mago_batalla_0 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_mago_batalla_0 1
execute if score @s sub_mago_batalla matches 4..8 unless score @s ap_mago_batalla_0 matches 2 run attribute @s irons_spellbooks:max_mana modifier remove 4827ff55-9b4a-5532-9a79-6afb6103be6f
execute if score @s sub_mago_batalla matches 4..8 unless score @s ap_mago_batalla_0 matches 2 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 4827ff55-9b4a-5532-9a79-6afb6103be6f "clases_mago_batalla" 0.1 multiply_base
execute if score @s sub_mago_batalla matches 4..8 unless score @s ap_mago_batalla_0 matches 2 run execute if score @s tmp matches 1 run scoreboard players set @s ap_mago_batalla_0 2
execute if score @s sub_mago_batalla matches 9..9 unless score @s ap_mago_batalla_0 matches 3 run attribute @s irons_spellbooks:max_mana modifier remove 4827ff55-9b4a-5532-9a79-6afb6103be6f
execute if score @s sub_mago_batalla matches 9..9 unless score @s ap_mago_batalla_0 matches 3 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 4827ff55-9b4a-5532-9a79-6afb6103be6f "clases_mago_batalla" 0.15 multiply_base
execute if score @s sub_mago_batalla matches 9..9 unless score @s ap_mago_batalla_0 matches 3 run execute if score @s tmp matches 1 run scoreboard players set @s ap_mago_batalla_0 3
execute if score @s sub_mago_batalla matches 10.. unless score @s ap_mago_batalla_0 matches 4 run attribute @s irons_spellbooks:max_mana modifier remove 4827ff55-9b4a-5532-9a79-6afb6103be6f
execute if score @s sub_mago_batalla matches 10.. unless score @s ap_mago_batalla_0 matches 4 run execute store success score @s tmp run attribute @s irons_spellbooks:max_mana modifier add 4827ff55-9b4a-5532-9a79-6afb6103be6f "clases_mago_batalla" 0.2 multiply_base
execute if score @s sub_mago_batalla matches 10.. unless score @s ap_mago_batalla_0 matches 4 run execute if score @s tmp matches 1 run scoreboard players set @s ap_mago_batalla_0 4
execute if score @s sub_mago_batalla matches 9.. unless score @s ap_mago_batalla_1 matches 1 run attribute @s irons_spellbooks:spell_resist modifier remove 6770db81-04fd-5bea-88ce-1b9facccb873
execute if score @s sub_mago_batalla matches 9.. unless score @s ap_mago_batalla_1 matches 1 run execute store success score @s tmp run attribute @s irons_spellbooks:spell_resist modifier add 6770db81-04fd-5bea-88ce-1b9facccb873 "clases_mago_batalla" 0.1 multiply_base
execute if score @s sub_mago_batalla matches 9.. unless score @s ap_mago_batalla_1 matches 1 run execute if score @s tmp matches 1 run scoreboard players set @s ap_mago_batalla_1 1

# BEGIN generated mana regeneration duration
execute if score @s mregen_t matches 1.. run scoreboard players remove @s mregen_t 1
execute if score @s mregen_t matches 0 if score @s mregen_a matches 1 run attribute @s irons_spellbooks:mana_regen modifier remove 5c74b67b-51da-5058-80f7-004e2a41337a
execute if score @s mregen_t matches 0 if score @s mregen_a matches 1 run scoreboard players set @s mregen_a 0
# END generated mana regeneration duration
