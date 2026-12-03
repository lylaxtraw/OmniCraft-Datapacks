execute unless score @s am_init matches 1 run function clases:perks/aplanador/mineral_init
scoreboard players set @s am_delta 0
execute unless score @s am_l00 matches 0.. run scoreboard players set @s am_l00 0
execute if entity @s[tag=sub_aplanador] if score @s am_b00 > @s am_l00 run scoreboard players operation @s am_delta = @s am_b00
execute if entity @s[tag=sub_aplanador] if score @s am_b00 > @s am_l00 run scoreboard players operation @s am_delta -= @s am_l00
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b00 matches 0.. run scoreboard players operation @s am_l00 = @s am_b00
execute unless score @s am_l01 matches 0.. run scoreboard players set @s am_l01 0
execute if entity @s[tag=sub_aplanador] if score @s am_b01 > @s am_l01 run scoreboard players operation @s am_delta = @s am_b01
execute if entity @s[tag=sub_aplanador] if score @s am_b01 > @s am_l01 run scoreboard players operation @s am_delta -= @s am_l01
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b01 matches 0.. run scoreboard players operation @s am_l01 = @s am_b01
execute unless score @s am_l02 matches 0.. run scoreboard players set @s am_l02 0
execute if entity @s[tag=sub_aplanador] if score @s am_b02 > @s am_l02 run scoreboard players operation @s am_delta = @s am_b02
execute if entity @s[tag=sub_aplanador] if score @s am_b02 > @s am_l02 run scoreboard players operation @s am_delta -= @s am_l02
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b02 matches 0.. run scoreboard players operation @s am_l02 = @s am_b02
execute unless score @s am_l03 matches 0.. run scoreboard players set @s am_l03 0
execute if entity @s[tag=sub_aplanador] if score @s am_b03 > @s am_l03 run scoreboard players operation @s am_delta = @s am_b03
execute if entity @s[tag=sub_aplanador] if score @s am_b03 > @s am_l03 run scoreboard players operation @s am_delta -= @s am_l03
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b03 matches 0.. run scoreboard players operation @s am_l03 = @s am_b03
execute unless score @s am_l04 matches 0.. run scoreboard players set @s am_l04 0
execute if entity @s[tag=sub_aplanador] if score @s am_b04 > @s am_l04 run scoreboard players operation @s am_delta = @s am_b04
execute if entity @s[tag=sub_aplanador] if score @s am_b04 > @s am_l04 run scoreboard players operation @s am_delta -= @s am_l04
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b04 matches 0.. run scoreboard players operation @s am_l04 = @s am_b04
execute unless score @s am_l05 matches 0.. run scoreboard players set @s am_l05 0
execute if entity @s[tag=sub_aplanador] if score @s am_b05 > @s am_l05 run scoreboard players operation @s am_delta = @s am_b05
execute if entity @s[tag=sub_aplanador] if score @s am_b05 > @s am_l05 run scoreboard players operation @s am_delta -= @s am_l05
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b05 matches 0.. run scoreboard players operation @s am_l05 = @s am_b05
execute unless score @s am_l06 matches 0.. run scoreboard players set @s am_l06 0
execute if entity @s[tag=sub_aplanador] if score @s am_b06 > @s am_l06 run scoreboard players operation @s am_delta = @s am_b06
execute if entity @s[tag=sub_aplanador] if score @s am_b06 > @s am_l06 run scoreboard players operation @s am_delta -= @s am_l06
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b06 matches 0.. run scoreboard players operation @s am_l06 = @s am_b06
execute unless score @s am_l07 matches 0.. run scoreboard players set @s am_l07 0
execute if entity @s[tag=sub_aplanador] if score @s am_b07 > @s am_l07 run scoreboard players operation @s am_delta = @s am_b07
execute if entity @s[tag=sub_aplanador] if score @s am_b07 > @s am_l07 run scoreboard players operation @s am_delta -= @s am_l07
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b07 matches 0.. run scoreboard players operation @s am_l07 = @s am_b07
execute unless score @s am_l08 matches 0.. run scoreboard players set @s am_l08 0
execute if entity @s[tag=sub_aplanador] if score @s am_b08 > @s am_l08 run scoreboard players operation @s am_delta = @s am_b08
execute if entity @s[tag=sub_aplanador] if score @s am_b08 > @s am_l08 run scoreboard players operation @s am_delta -= @s am_l08
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b08 matches 0.. run scoreboard players operation @s am_l08 = @s am_b08
execute unless score @s am_l09 matches 0.. run scoreboard players set @s am_l09 0
execute if entity @s[tag=sub_aplanador] if score @s am_b09 > @s am_l09 run scoreboard players operation @s am_delta = @s am_b09
execute if entity @s[tag=sub_aplanador] if score @s am_b09 > @s am_l09 run scoreboard players operation @s am_delta -= @s am_l09
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b09 matches 0.. run scoreboard players operation @s am_l09 = @s am_b09
execute unless score @s am_l10 matches 0.. run scoreboard players set @s am_l10 0
execute if entity @s[tag=sub_aplanador] if score @s am_b10 > @s am_l10 run scoreboard players operation @s am_delta = @s am_b10
execute if entity @s[tag=sub_aplanador] if score @s am_b10 > @s am_l10 run scoreboard players operation @s am_delta -= @s am_l10
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b10 matches 0.. run scoreboard players operation @s am_l10 = @s am_b10
execute unless score @s am_l11 matches 0.. run scoreboard players set @s am_l11 0
execute if entity @s[tag=sub_aplanador] if score @s am_b11 > @s am_l11 run scoreboard players operation @s am_delta = @s am_b11
execute if entity @s[tag=sub_aplanador] if score @s am_b11 > @s am_l11 run scoreboard players operation @s am_delta -= @s am_l11
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b11 matches 0.. run scoreboard players operation @s am_l11 = @s am_b11
execute unless score @s am_l12 matches 0.. run scoreboard players set @s am_l12 0
execute if entity @s[tag=sub_aplanador] if score @s am_b12 > @s am_l12 run scoreboard players operation @s am_delta = @s am_b12
execute if entity @s[tag=sub_aplanador] if score @s am_b12 > @s am_l12 run scoreboard players operation @s am_delta -= @s am_l12
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b12 matches 0.. run scoreboard players operation @s am_l12 = @s am_b12
execute unless score @s am_l13 matches 0.. run scoreboard players set @s am_l13 0
execute if entity @s[tag=sub_aplanador] if score @s am_b13 > @s am_l13 run scoreboard players operation @s am_delta = @s am_b13
execute if entity @s[tag=sub_aplanador] if score @s am_b13 > @s am_l13 run scoreboard players operation @s am_delta -= @s am_l13
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b13 matches 0.. run scoreboard players operation @s am_l13 = @s am_b13
execute unless score @s am_l14 matches 0.. run scoreboard players set @s am_l14 0
execute if entity @s[tag=sub_aplanador] if score @s am_b14 > @s am_l14 run scoreboard players operation @s am_delta = @s am_b14
execute if entity @s[tag=sub_aplanador] if score @s am_b14 > @s am_l14 run scoreboard players operation @s am_delta -= @s am_l14
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b14 matches 0.. run scoreboard players operation @s am_l14 = @s am_b14
execute unless score @s am_l15 matches 0.. run scoreboard players set @s am_l15 0
execute if entity @s[tag=sub_aplanador] if score @s am_b15 > @s am_l15 run scoreboard players operation @s am_delta = @s am_b15
execute if entity @s[tag=sub_aplanador] if score @s am_b15 > @s am_l15 run scoreboard players operation @s am_delta -= @s am_l15
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b15 matches 0.. run scoreboard players operation @s am_l15 = @s am_b15
execute unless score @s am_l16 matches 0.. run scoreboard players set @s am_l16 0
execute if entity @s[tag=sub_aplanador] if score @s am_b16 > @s am_l16 run scoreboard players operation @s am_delta = @s am_b16
execute if entity @s[tag=sub_aplanador] if score @s am_b16 > @s am_l16 run scoreboard players operation @s am_delta -= @s am_l16
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b16 matches 0.. run scoreboard players operation @s am_l16 = @s am_b16
execute unless score @s am_l17 matches 0.. run scoreboard players set @s am_l17 0
execute if entity @s[tag=sub_aplanador] if score @s am_b17 > @s am_l17 run scoreboard players operation @s am_delta = @s am_b17
execute if entity @s[tag=sub_aplanador] if score @s am_b17 > @s am_l17 run scoreboard players operation @s am_delta -= @s am_l17
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b17 matches 0.. run scoreboard players operation @s am_l17 = @s am_b17
execute unless score @s am_l18 matches 0.. run scoreboard players set @s am_l18 0
execute if entity @s[tag=sub_aplanador] if score @s am_b18 > @s am_l18 run scoreboard players operation @s am_delta = @s am_b18
execute if entity @s[tag=sub_aplanador] if score @s am_b18 > @s am_l18 run scoreboard players operation @s am_delta -= @s am_l18
execute if entity @s[tag=sub_aplanador] if score @s am_delta matches 1.. run function clases:perks/aplanador/mineral_roll
execute if score @s am_b18 matches 0.. run scoreboard players operation @s am_l18 = @s am_b18
