function clases:admin/aura_test/clear
summon minecraft:armor_stand ~2 ~ ~ {NoGravity:1b,Invulnerable:1b,Small:1b,ShowArms:1b,CustomName:'{"text": "Fuente de aura de prueba", "color": "gold"}',CustomNameVisible:1b,Tags:["clases_aura_test"]}
item replace entity @e[type=minecraft:armor_stand,tag=clases_aura_test,limit=1,sort=nearest] weapon.mainhand with minecraft:white_banner
