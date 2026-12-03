scoreboard players operation @s hcalc = @s hplay
scoreboard players operation @s hcalc /= #3600 hcfg
scoreboard players operation @s hrem = @s hplay
scoreboard players operation @s hrem %= #3600 hcfg
scoreboard players operation @s hrem /= #60 hcfg
tellraw @s [{"text":"Horas esta semana: ","color":"gold"},{"score":{"name":"@s","objective":"hcalc"},"color":"yellow"},{"text":" h ","color":"yellow"},{"score":{"name":"@s","objective":"hrem"},"color":"yellow"},{"text":" min","color":"yellow"}]
execute if score @s hreq matches 1.. run tellraw @s [{"text":"Requisito: ","color":"gray"},{"score":{"name":"@s","objective":"hreq"},"color":"aqua"},{"text":" h","color":"aqua"}]
execute unless score @s hreq matches 1.. run tellraw @s {"text":"El staff aun no te asigna un requisito semanal.","color":"gray"}
scoreboard players operation @s hleft = @s hreq
scoreboard players operation @s hleft *= #3600 hcfg
execute if score @s hreq matches 1.. if score @s hplay >= @s hleft run tellraw @s {"text":"Requisito semanal cumplido.","color":"green"}
execute if score @s hreq matches 1.. if score @s hplay < @s hleft run tellraw @s {"text":"Aun no alcanzas el requisito semanal.","color":"red"}
