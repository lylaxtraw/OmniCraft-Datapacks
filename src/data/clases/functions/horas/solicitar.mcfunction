execute if score @s hrequest matches 1.. run tellraw @s {"text":"Ya hay una solicitud de horas pendiente; el staff la revisará.","color":"yellow"}
execute unless score @s hrequest matches 1.. run tellraw @s {"text":"Solicitud enviada. El staff asignará tu requisito semanal.","color":"green"}
execute unless score @s hrequest matches 1.. run openguiscreen clases_horas_solicitud
execute unless score @s hrequest matches 1.. run tellraw @a[tag=clases_staff] [{"selector":"@s"},{"text":" solicitó la asignación de horas semanales.","color":"yellow"}]
execute unless score @s hrequest matches 1.. run scoreboard players set @s hrequest 1
scoreboard players set @s onboarding 3
