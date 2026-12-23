execute as @a[tag=!clases_initialized] run function clases:init
scoreboard players enable @a horas
execute as @a unless score @s hplay matches 0.. run scoreboard players set @s hplay 0
execute as @a unless score @s hreq matches 0.. run scoreboard players set @s hreq 0
execute as @a unless score @s fac_id matches 0.. run scoreboard players set @s fac_id 0
execute as @a unless score @s hweekid = #week hweek run function clases:horas/sincronizar_semana
execute as @a[scores={horas=1}] run openguiscreen clases_horas
execute as @a[scores={horas=99}] run function clases:horas/mostrar
execute as @a[scores={horas=2}] run function clases:horas/solicitar
execute as @a[scores={horas=3}] run function clases:horas/omitir
scoreboard players set @a[scores={horas=1..}] horas 0
scoreboard players add #timer hcfg 1
execute if score #timer hcfg >= #20 hcfg run function clases:horas/segundo
scoreboard players add #top_timer hcfg 1
execute if score #top_timer hcfg >= #600 hcfg run function clases:top/rotar
scoreboard players enable @a skilltree
scoreboard players enable @a perks
scoreboard players enable @a conv_levels
execute as @a[scores={conv_levels=1..}] run function clases:conv/cantidad
scoreboard players set @a[scores={conv_levels=1..}] conv_levels 0
scoreboard players enable @a convertir
execute as @a[scores={convertir=1..}] run function clases:conv/dispatch
scoreboard players set @a[scores={convertir=1..}] convertir 0
execute as @a[scores={skilltree=1..}] run function clases:menu/dispatch
execute as @a[scores={perks=1}] run function clases:menu/perks
execute as @a[scores={perks=100}] run function clases:menu/perks_chat_fallback
execute as @a[scores={perks=2..41}] run function clases:menu/perks_dispatch
execute as @a[scores={perks=50..94}] run function clases:menu/perks_gui_dispatch
execute as @a[scores={perks=95..99}] run function clases:perks/dispatch
execute as @a[scores={perks=101..}] run function clases:perks/dispatch
execute as @a[scores={perks=42}] run function clases:menu/perks_owned_sub
execute as @a[scores={perks=43}] run function clases:menu/perks_next
execute as @a[scores={perks=44}] run function clases:menu/perks_previous
scoreboard players set @a[scores={perks=1..}] perks 0
execute as @a[tag=!clases_sync] run function clases:tree/deny_all
scoreboard players add #t clases_t 1
execute if score #t clases_t matches 20.. run execute as @a run function clases:lootr/sync_tags
execute if score #t clases_t matches 20.. run function clases:general/recalcular

scoreboard players enable @a pranks
scoreboard players enable @a prank_rep
scoreboard players remove @a[scores={conv_cd=1..}] conv_cd 1
execute as @a[scores={pranks=1..}] run function clases:pranks/dispatch
scoreboard players set @a[scores={pranks=1..}] pranks 0
execute as @a[scores={prank_rep=1..}] run function clases:pranks/reportar_elegir
scoreboard players set @a[scores={prank_rep=1..}] prank_rep 0
scoreboard players add #prank_timer hcfg 1
execute if score #prank_timer hcfg >= #600 hcfg run function clases:pranks/mantenimiento
scoreboard players add @a[scores={onboarding=1..2}] onboarding_ticks 1
execute as @a[scores={onboarding=1,onboarding_ticks=200..}] unless score @s sub_sel matches 1.. run function clases:onboarding/reabrir
execute as @a[scores={onboarding=2,onboarding_ticks=200..}] run function clases:onboarding/horas_reabrir
execute as @a[scores={onboarding=0,cl_sel=0}] run function clases:onboarding/abrir
execute as @a[scores={conv_pending=1..}] run function clases:conv/procesar_nivel

execute as @a unless score @s afk_state matches 0.. run scoreboard players set @s afk_state 0

scoreboard players enable @a afk
execute as @a[scores={afk=1}] run function clases:afk/activar
execute as @a[scores={afk=2}] run function clases:afk/desactivar
scoreboard players set @a[scores={afk=1..}] afk 0
execute at @e[type=minecraft:marker,tag=clases_rtp_button] run function clases:admin/spawn/boton
# /trigger rtp: RTP para todos los jugadores (sin OP)
scoreboard players enable @a rtp
scoreboard players remove @a[scores={rtp_cd=1..}] rtp_cd 1
execute as @a[scores={rtp=1..}] at @s run function clases:admin/spawn/rtp_trigger
scoreboard players set @a[scores={rtp=1..}] rtp 0

# Reaplicar perks tras morir
execute as @a[scores={clases_muerte=1..}] run function clases:perks/al_reaparecer
# /trigger fine_silk: 5 stacks de hilo + 4 stacks de ojos de araña -> 1 Fine Silk (sin OP)
scoreboard players enable @a fine_silk
execute as @a[scores={fine_silk=1..}] run function clases:crafteo/fine_silk
scoreboard players set @a[scores={fine_silk=1..}] fine_silk 0
