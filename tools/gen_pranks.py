"""Genera el sistema de pranks (funciones .mcfunction) en src/.

Uso: python3 tools/gen_pranks.py   (antes de tools/build.py)

Fuente unica de verdad: niveles, descripciones, costos y equipos con insignia.
Los equipos de insignia se construyen a partir de los prefijos reales de clase,
faccion y AFK que ya existen en el datapack, asi que si cambias un prefijo
basta con volver a ejecutar este script.
"""
import json
import re
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FUNC = ROOT / "src/data/clases/functions"
PR = FUNC / "pranks"
ADM = FUNC / "admin/pranks"

LEVELS = [
    (0, "Neutro", "aqua",
     "No me interesa ser partícipe en ningún tipo de violencia, y te pido que respetes esto. Me encuentro abierto al PvP amistoso e igualado, y cosas inofensivas como construcciones de no más de 250 bloques y que sean molestas, mas no intrusivas o fuera de tono, como pilares de tierra alrededor de mi base; y puedes esperar a que yo te haga lo mismo."),
    (1, "Intento de Guerrero", "green",
     "No quiero que me toques nada ni me robes, tampoco puedes construirme cosas de más de 100 bloques y al matarme debes guardar TODAS mis cosas (incluso lo que se mezcle con tu inventario); pero yo con todo gusto te hago la vida un infierno."),
    (2, "Miedoso Valiente", "yellow",
     "Puedes llenarme la casa de bichos, dejar bloques tirados, construirme cosas de máximo 750 bloques, dejar carteles y demás; pero al matarme debes guardar las cosas que tire, si algo se mezcla con tu inventario te lo puedes quedar."),
    (3, "Medio Promedio", "gold",
     "Eres libre de matarme y guardar mis cosas si quieres, puedes construirme cosas con máximo 1500 bloques, ocúltame aldeanos o cofres y dame las coordenadas de dónde estén. Eso sí, dentro de mi base o granjas solo puedes dejar carteles, entidades, construcciones o moverme cosas, pero romper no."),
    (4, "Pain Enjoyer", "red",
     "Mátame y esconde mis cosas, construye con máximo de 3000 bloques, ocúltame cosas y dame pistas de cómo hallarlos, mátame 2 o 3 aldeanos; llename todo de entidades, rompe bloques en mis bases (siempre y cuando no tengan efectos secundarios) y puedes robarme de mi granja y base, pero no más de 20 distintas cosas (y no pueden pasar de los 10 items)."),
    (5, "Masoquista Chad", "dark_red",
     "Quiero sufrir. Mátame y quema todo, construye lo que quieras con 5000 bloques, ocúltame cosas y solo dame 1 pista vaga (que me lleve directo a las cosas), mata entre 10 a 15 aldeanos, no dejes espacio sin cartel en mi base, rompe los bloques que creas necesarios (de nuevo, que no tengan efectos secundarios), róbame hasta 3 cofres dobles sin importar qué tanto te lleves, vacía mis granjas y llena mis cofres con basura."),
    (6, "Nah', I'd win", "dark_purple",
     "Hazme todo. Mátame, rompe todos mis cofres, acaba con todos mis aldeanos, no hay límites para los bloques que puedes poner ni romper, jódeme la vida, acaba con mis ganas de jugar, rompe mis granjas y róbame todo lo que quieras, escóndeme todo y solo dámelo si me rindo. Eres libre de hacerme lo que quieras. Intenta destruir mi espíritu, hacer doblegar mi voluntad, forzarme a rendirme."),
]

# Costos por nivel subido (una opcion a elegir) y por nivel bajado desde P5/P6.
COST_UP = [(3, "stacks de hierro"), (10, "stacks de carbón"), (20, "stacks de redstone"),
           (20, "stacks de lapislázuli"), (10, "stacks de cuarzo"), (32, "stacks de bloques de cobre")]
COST_DOWN = [(64, "bloques de diamante"), (128, "bloques de oro"), (16, "bloques de netherite")]

SLOTS = 64          # solicitudes simultaneas con texto de dónde/cuándo
MAX_REPORT = 40     # jugadores listados al reportar
FAC_KEYS = "clrtsx"


def j(obj):
    return json.dumps(obj, ensure_ascii=False, separators=(",", ":"))


def tr(target, comp):
    return f"tellraw {target} {j(comp)}"


def write(path, lines):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def base_teams():
    """Devuelve [(sufijo_variante, equipo_base|None, color|None, prefijo_json|None)]."""
    props = {}
    sources = [FUNC / "load.mcfunction", FUNC / "admin/faccion/crear_teams.mcfunction",
               FUNC / "afk/crear_team.mcfunction"]
    for src in sources:
        for line in src.read_text(encoding="utf-8").splitlines():
            m = re.match(r"team modify (\S+) (color|prefix) (.+)$", line)
            if m:
                props.setdefault(m.group(1), {})[m.group(2)] = m.group(3).strip()
    out = []
    for key in ("constructor", "luchador", "roleador", "tecnico", "casual", "terreneitor"):
        out.append((f"c_{key}", f"cls_{key}"))
    for n in range(1, 17):
        for k in FAC_KEYS:
            out.append((f"f_{k}_{n:02}", f"fac_{k}_{n:02}"))
    out.append(("_afk", "clases_afk"))
    result = []
    for suffix, base in out:
        p = props[base]
        result.append((suffix, base, p.get("color"), json.loads(p["prefix"])))
    result.append(("_none", None, None, None))
    return result


def team_name(level, suffix):
    return f"p{level}{suffix}"


def gen_teams():
    bases = base_teams()
    create, strip = [], []
    for level, label, color, _ in LEVELS:
        badge = {"text": f"[P{level}] ", "color": color}
        for suffix, base, tcolor, prefix in bases:
            name = team_name(level, suffix)
            assert len(name) <= 16, name
            create.append(f"team add {name}")
            if tcolor:
                create.append(f"team modify {name} color {tcolor}")
            create.append(f"team modify {name} prefix {j([badge] + ([prefix] if prefix else []))}")
            if base:
                strip.append(f"execute if entity @s[team={name}] run team join {base} @s")
            else:
                strip.append(f"execute if entity @s[team={name}] run team leave @s")
    write(PR / "crear_teams.mcfunction", create)
    write(PR / "quitar_insignia.mcfunction", strip)
    for level, *_ in LEVELS:
        lines = []
        for suffix, base, *_ in bases:
            name = team_name(level, suffix)
            sel = f"team={base}" if base else "team="
            lines.append(f"execute if entity @s[{sel}] run team join {name} @s")
        write(PR / f"poner_{level}.mcfunction", lines)
    ins = ["function clases:pranks/quitar_insignia"]
    for level, *_ in LEVELS:
        ins.append(f"execute if score @s prank_set matches 1 if score @s prank_lvl matches {level} run function clases:pranks/poner_{level}")
    write(PR / "insignia.mcfunction", ins)


def gen_descriptions():
    for level, name, color, text in LEVELS:
        write(PR / f"desc_{level}.mcfunction", [
            tr("@s", {"text": f"══ Dificultad {level}: {name} ══", "color": color, "bold": True}),
            tr("@s", {"text": f"\"{text}\"", "color": "white"}),
        ])


def gen_slots():
    alloc = ["scoreboard players set #new hcfg 0", "scoreboard players set @s prank_rid 0"]
    for i in range(1, SLOTS + 1):
        c = f"execute if score #new hcfg matches 0 unless score #s{i} hcfg matches 1"
        alloc += [f"{c} run scoreboard players set @s prank_rid {i}",
                  f"{c} run scoreboard players set #s{i} hcfg 1",
                  f"execute if score #new hcfg matches 0 if score @s prank_rid matches {i} run scoreboard players set #new hcfg 1"]
    alloc.append("execute if score #new hcfg matches 0 run " + tr("@a[tag=clases_staff]", {"text": "Aviso: no quedan espacios para guardar dónde/cuándo; avisa al desarrollador.", "color": "red"}))
    write(PR / "slot_alloc.mcfunction", alloc)
    write(PR / "slot_guardar.mcfunction", [
        f"execute if score @s prank_rid matches {i} run data modify storage clases:pranks agenda.s{i} set from storage clases:pranks tmp"
        for i in range(1, SLOTS + 1)])
    write(PR / "slot_mostrar.mcfunction", [
        f"execute if score @s prank_rid matches {i} run tellraw @s "
        + j([{"text": "Dónde: ", "color": "gold"}, {"nbt": f"agenda.s{i}.donde", "storage": "clases:pranks", "color": "white"},
             {"text": "\nCuándo: ", "color": "gold"}, {"nbt": f"agenda.s{i}.cuando", "storage": "clases:pranks", "color": "white"}])
        for i in range(1, SLOTS + 1)])
    free = []
    for i in range(1, SLOTS + 1):
        free += [f"execute if score @s prank_rid matches {i} run scoreboard players set #s{i} hcfg 0",
                 f"execute if score @s prank_rid matches {i} run data remove storage clases:pranks agenda.s{i}"]
    free.append("scoreboard players set @s prank_rid 0")
    write(PR / "slot_free.mcfunction", free)


def gen_requests():
    write(PR / "dispatch.mcfunction", [
        "execute if score @s pranks matches 1 run openguiscreen clases_pranks",
        "execute if score @s pranks matches 2 run function clases:pranks/ver_mi_nivel",
        "execute if score @s pranks matches 3 run openguiscreen clases_pranks_niveles",
        "execute if score @s pranks matches 4 run function clases:pranks/estado",
        "execute if score @s pranks matches 5 run function clases:pranks/cancelar",
        "execute if score @s pranks matches 6 run function clases:pranks/reportar_lista",
        "execute if score @s pranks matches 7 run function clases:pranks/inmunidad",
        "execute if score @s pranks matches 8 run openguiscreen clases_pranks_costos",
        "execute if score @s pranks matches 9 run function clases:pranks/costos_chat",
        *[f"execute if score @s pranks matches {10 + n} run openguiscreen clases_pranks_info_{n}" for n in range(7)],
        "execute if score @s pranks matches 20..26 run function clases:pranks/elegir_pre",
        "execute if score @s pranks matches 90 if entity @s[tag=clases_staff] run openguiscreen clases_pranks_staff",
        "execute if score @s pranks matches 99 run function clases:pranks/menu_chat",
    ])
    write(PR / "elegir_pre.mcfunction", [
        "scoreboard players operation @s prank_sel = @s pranks",
        "scoreboard players remove @s prank_sel 20",
        "scoreboard players set #first hcfg 0",
        "execute unless score @s prank_set matches 1 run scoreboard players set #first hcfg 1",
        "execute if score #first hcfg matches 1 run function clases:pranks/primera_eleccion",
        "execute if score #first hcfg matches 0 run function clases:pranks/solicitar",
    ])
    write(PR / "primera_eleccion.mcfunction", [
        "scoreboard players operation @s prank_lvl = @s prank_sel",
        "scoreboard players set @s prank_set 1",
        "function clases:pranks/insignia",
        tr("@s", {"text": "Elegiste tu nivel de prank (la primera elección no tiene costo). Para cambiarlo después tendrás que pedirlo al staff.", "color": "green"}),
        tr("@a[tag=clases_staff]", [{"selector": "@s"}, {"text": " eligió su nivel de prank inicial: P", "color": "gray"}, {"score": {"name": "@s", "objective": "prank_lvl"}}]),
        "function clases:pranks/ver_mi_nivel",
    ])
    ver = [
        "execute unless score @s prank_set matches 1 run " + tr("@s", {"text": "Aún no elegiste tu nivel de prank. Elige uno para continuar.", "color": "yellow"}),
        "execute unless score @s prank_set matches 1 run openguiscreen clases_pranks_niveles",
    ]
    for n in range(7):
        ver.append(f"execute if score @s prank_set matches 1 if score @s prank_lvl matches {n} run openguiscreen clases_pranks_mi_{n}")
        ver.append(f"execute if score @s prank_set matches 1 if score @s prank_lvl matches {n} run function clases:pranks/desc_{n}")
    ver.append("execute if score @s prank_set matches 1 run " + tr("@s", [{"text": "Vales de inmunidad: ", "color": "gray"}, {"score": {"name": "@s", "objective": "prank_vale"}}]))
    write(PR / "ver_mi_nivel.mcfunction", ver)

    write(PR / "solicitar.mcfunction", [
        "scoreboard players set #ok hcfg 1",
        "execute if score @s prank_sel = @s prank_lvl run " + tr("@s", {"text": "Ya estás en ese nivel.", "color": "yellow"}),
        "execute if score @s prank_sel = @s prank_lvl run scoreboard players set #ok hcfg 0",
        "execute if score #ok hcfg matches 1 if score @s prank_req matches 1.. run " + tr("@s", {"text": "Ya tienes una solicitud en curso. Cancélala desde el menú de pranks si quieres pedir otra.", "color": "yellow"}),
        "execute if score #ok hcfg matches 1 if score @s prank_req matches 1.. run scoreboard players set #ok hcfg 0",
        "execute if score #ok hcfg matches 1 if score @s prank_sel > @s prank_lvl unless score #viernes hcfg matches 1 run " + tr("@s", {"text": "Los aumentos de prank solo se pueden pedir los viernes. Si hoy es viernes, avisa al staff para que active el día.", "color": "red"}),
        "execute if score #ok hcfg matches 1 if score @s prank_sel > @s prank_lvl unless score #viernes hcfg matches 1 run scoreboard players set #ok hcfg 0",
        "execute if score #ok hcfg matches 1 run function clases:pranks/crear_solicitud",
    ])
    write(PR / "crear_solicitud.mcfunction", [
        "scoreboard players operation @s prank_req_to = @s prank_sel",
        "scoreboard players set @s prank_req 1",
        "scoreboard players set @s prank_req_t 0",
        "execute if score @s prank_req_to > @s prank_lvl run scoreboard players set @s prank_req_t 1",
        "execute if score @s prank_req_to < @s prank_lvl run scoreboard players set @s prank_req_t 2",
        "scoreboard players operation @s prank_req_m = @s prank_req_to",
        "scoreboard players operation @s prank_req_m -= @s prank_lvl",
        "execute if score @s prank_req_t matches 2 run scoreboard players operation @s prank_req_m *= #menos1 hcfg",
        "execute if score @s prank_req_t matches 2 if score @s prank_lvl matches ..4 run scoreboard players set @s prank_req_m 0",
        "scoreboard players set @s prank_req_vale 0",
        "execute if score @s prank_req_t matches 2 if score @s prank_lvl matches 5 run scoreboard players set @s prank_req_vale 1",
        "function clases:pranks/slot_alloc",
        tr("@a[tag=clases_staff]", [
            {"text": "[Pranks] ", "color": "light_purple"}, {"selector": "@s"},
            {"text": " pide cambiar de P", "color": "yellow"}, {"score": {"name": "@s", "objective": "prank_lvl"}},
            {"text": " a P", "color": "yellow"}, {"score": {"name": "@s", "objective": "prank_req_to"}},
            {"text": ". "}, {"text": "[Ver solicitudes]", "color": "gold", "clickEvent": {"action": "run_command", "value": "/function clases:admin/pranks/solicitudes"}},
        ]),
        tr("@s", {"text": "Solicitud enviada al staff. Te avisaremos dónde y cuándo entregar el pago.", "color": "green"}),
        "function clases:pranks/costo_chat",
        "openguiscreen clases_pranks_estado_pendiente",
    ])
    # costos
    up = []
    for base, label in COST_UP:
        up += [f"scoreboard players set #c hcfg {base}", "scoreboard players operation #c hcfg *= @s prank_req_m",
               tr("@s", [{"text": " • ", "color": "gray"}, {"score": {"name": "#c", "objective": "hcfg"}, "color": "aqua"}, {"text": f" {label}"}])]
    write(PR / "costo_aumento.mcfunction", [tr("@s", {"text": "Costo del aumento (entrega UNA de estas opciones al staff):", "color": "gold"})] + up)
    down = []
    for base, label in COST_DOWN:
        down += [f"scoreboard players set #c hcfg {base}", "scoreboard players operation #c hcfg *= @s prank_req_m",
                 tr("@s", [{"text": " • ", "color": "gray"}, {"score": {"name": "#c", "objective": "hcfg"}, "color": "aqua"}, {"text": f" {label}"}])]
    write(PR / "costo_degrado.mcfunction", [tr("@s", {"text": "Costo del degradado (entrega UNA de estas opciones al staff):", "color": "gold"})] + down
          + ["execute if score @s prank_req_vale matches 1 run " + tr("@s", {"text": "Recibirás 1 vale de inmunidad que se activa el mismo día del cambio.", "color": "green"})])
    write(PR / "costo_chat.mcfunction", [
        "execute if score @s prank_req_t matches 1 run function clases:pranks/costo_aumento",
        "execute if score @s prank_req_t matches 2 if score @s prank_req_m matches 1.. run function clases:pranks/costo_degrado",
        "execute if score @s prank_req_t matches 2 if score @s prank_req_m matches 0 run " + tr("@s", {"text": "Este degradado no tiene costo en minerales.", "color": "green"}),
    ])
    gen_cost = [
        tr("@s", {"text": "══ Costos de cambio de nivel ══", "color": "gold", "bold": True}),
        tr("@s", {"text": "Aumentar (solo viernes), por cada nivel que subes, UNA opción:", "color": "yellow"}),
        *[tr("@s", {"text": f" • {b} {l}", "color": "white"}) for b, l in COST_UP],
        tr("@s", {"text": "Bajar desde P5 (o P6), por cada nivel que bajas, UNA opción:", "color": "yellow"}),
        *[tr("@s", {"text": f" • {b} {l}", "color": "white"}) for b, l in COST_DOWN],
        tr("@s", {"text": "Ejemplo: P5 → P1 son 4 niveles: 256 bloques de diamante, 512 de oro o 64 de netherite. Al bajar desde P5 recibes 1 vale de inmunidad.", "color": "gray"}),
    ]
    write(PR / "costos_chat.mcfunction", gen_cost)
    write(PR / "estado.mcfunction", [
        "execute unless score @s prank_req matches 1.. run " + tr("@s", {"text": "No tienes ninguna solicitud de cambio de nivel.", "color": "gray"}),
        "execute unless score @s prank_req matches 1.. run openguiscreen clases_pranks_estado_sin",
        "execute if score @s prank_req matches 1 run " + tr("@s", [{"text": "Solicitud pendiente: P", "color": "yellow"}, {"score": {"name": "@s", "objective": "prank_lvl"}}, {"text": " → P"}, {"score": {"name": "@s", "objective": "prank_req_to"}}, {"text": ". El staff aún no define dónde ni cuándo."}]),
        "execute if score @s prank_req matches 1 run openguiscreen clases_pranks_estado_pendiente",
        "execute if score @s prank_req matches 2 run " + tr("@s", [{"text": "Cambio programado: P", "color": "green"}, {"score": {"name": "@s", "objective": "prank_lvl"}}, {"text": " → P"}, {"score": {"name": "@s", "objective": "prank_req_to"}}]),
        "execute if score @s prank_req matches 2 run function clases:pranks/slot_mostrar",
        "execute if score @s prank_req matches 2 run openguiscreen clases_pranks_estado_programada",
        "execute if score @s prank_req matches 1.. run function clases:pranks/costo_chat",
    ])
    write(PR / "limpiar_solicitud.mcfunction", [
        "function clases:pranks/slot_free",
        "scoreboard players reset @s prank_req",
        "scoreboard players reset @s prank_req_to",
        "scoreboard players reset @s prank_req_t",
        "scoreboard players reset @s prank_req_m",
        "scoreboard players reset @s prank_req_vale",
    ])
    write(PR / "cancelar.mcfunction", [
        "scoreboard players set #ok hcfg 0",
        "execute if score @s prank_req matches 1.. run scoreboard players set #ok hcfg 1",
        "execute if score #ok hcfg matches 0 run " + tr("@s", {"text": "No tienes ninguna solicitud que cancelar.", "color": "gray"}),
        "execute if score #ok hcfg matches 1 run function clases:pranks/limpiar_solicitud",
        "execute if score #ok hcfg matches 1 run " + tr("@s", {"text": "Solicitud cancelada.", "color": "yellow"}),
        "execute if score #ok hcfg matches 1 run " + tr("@a[tag=clases_staff]", [{"text": "[Pranks] ", "color": "light_purple"}, {"selector": "@s"}, {"text": " canceló su solicitud de cambio de nivel.", "color": "gray"}]),
        "function clases:pranks/estado",
    ])
    # inmunidad
    write(PR / "inmunidad.mcfunction", [
        "execute if score @s prank_inm matches 1 run " + tr("@s", {"text": "Tu inmunidad ya está activa.", "color": "yellow"}),
        "execute unless score @s prank_inm matches 1 unless score @s prank_vale matches 1.. run " + tr("@s", {"text": "No tienes vales de inmunidad. Se otorga 1 al bajar de P5 a un nivel menor.", "color": "red"}),
        "execute unless score @s prank_inm matches 1 if score @s prank_vale matches 1.. run function clases:pranks/inmunidad_ok",
    ])
    write(PR / "inmunidad_ok.mcfunction", [
        "scoreboard players remove @s prank_vale 1",
        "scoreboard players set @s prank_inm 1",
        tr("@a", [{"selector": "@s"}, {"text": " activó su inmunidad de prank. No se le puede hacer pranks hasta que el staff la cierre.", "color": "aqua"}]),
        tr("@s", [{"text": "Inmunidad activada. Vales restantes: ", "color": "green"}, {"score": {"name": "@s", "objective": "prank_vale"}}]),
        "openguiscreen clases_pranks_inmunidad",
    ])
    # reportes
    rl = ["tag @s add prank_reporter", "scoreboard players reset @a prank_pid", "scoreboard players set #n hcfg 0",
          "execute as @a[tag=!prank_reporter] run function clases:pranks/asignar_pid",
          tr("@s", {"text": "══ Reportar a un jugador por no respetar los niveles de prank ══", "color": "red", "bold": True}),
          "execute unless entity @a[tag=!prank_reporter] run " + tr("@s", {"text": "No hay otros jugadores conectados.", "color": "gray"})]
    for i in range(1, MAX_REPORT + 1):
        rl.append(f"execute as @a[tag=!prank_reporter,scores={{prank_pid={i}}}] run tellraw @a[tag=prank_reporter] "
                  + j({"text": "", "clickEvent": {"action": "run_command", "value": f"/trigger prank_rep set {i}"},
                       "hoverEvent": {"action": "show_text", "contents": "Enviar reporte al staff"},
                       "extra": [{"text": "[Reportar a ", "color": "red"}, {"selector": "@s", "color": "white"}, {"text": "]", "color": "red"}]}))
    rl.append("tag @s remove prank_reporter")
    write(PR / "reportar_lista.mcfunction", rl)
    write(PR / "asignar_pid.mcfunction", ["scoreboard players add #n hcfg 1", "scoreboard players operation @s prank_pid = #n hcfg"])
    write(PR / "reportar_elegir.mcfunction", [
        "tag @s add prank_reporter",
        "scoreboard players operation #sel hcfg = @s prank_rep",
        "scoreboard players set #found hcfg 0",
        "execute as @a[tag=!prank_reporter] if score @s prank_pid = #sel hcfg run function clases:pranks/reportar_a",
        "execute if score #found hcfg matches 0 run " + tr("@s", {"text": "Ese jugador ya no está conectado o la lista caducó. Abre de nuevo el reporte.", "color": "red"}),
        "scoreboard players reset @a prank_pid",
        "tag @s remove prank_reporter",
    ])
    write(PR / "reportar_a.mcfunction", [
        "scoreboard players set #found hcfg 1",
        "scoreboard players add @s prank_rep_n 1",
        tr("@a[tag=clases_staff]", [{"text": "[Reporte de pranks] ", "color": "red"}, {"selector": "@a[tag=prank_reporter,limit=1]"},
                                    {"text": " reportó a "}, {"selector": "@s"}, {"text": " (nivel P"}, {"score": {"name": "@s", "objective": "prank_lvl"}},
                                    {"text": ", reportes acumulados: "}, {"score": {"name": "@s", "objective": "prank_rep_n"}}, {"text": ")."}]),
        tr("@a[tag=prank_reporter]", [{"text": "Reporte enviado al staff sobre ", "color": "green"}, {"selector": "@s"}, {"text": "."}]),
    ])
    # mantenimiento y avisos
    write(PR / "mantenimiento.mcfunction", [
        "scoreboard players set #prank_timer hcfg 0",
        "execute as @a[scores={prank_set=1}] run function clases:pranks/insignia",
        "execute as @a[scores={prank_set=0},tag=!prank_avisado] run " + tr("@s", {"text": "Aún no elegiste tu nivel de prank. Usa /trigger pranks para elegirlo.", "color": "light_purple"}),
        "tag @a[scores={prank_set=0},tag=!prank_avisado] add prank_avisado",
    ])
    write(PR / "menu_chat.mcfunction", [
        tr("@s", {"text": "══ Pranks ══", "color": "light_purple", "bold": True}),
        tr("@s", [btn("[Mi nivel]", 2), {"text": " "}, btn("[Elegir nivel]", 3), {"text": " "}, btn("[Mi solicitud]", 4)]),
        tr("@s", [btn("[Costos]", 9), {"text": " "}, btn("[Reportar]", 6), {"text": " "}, btn("[Inmunidad]", 7)]),
        tr("@s", {"text": "Ver descripción de cada nivel:", "color": "gray"}),
        tr("@s", [btn(f"[P{n}] ", 10 + n, c) for n, _, c, _ in LEVELS]),
    ])


def btn(label, value, color="gold"):
    return {"text": label, "color": color, "clickEvent": {"action": "run_command", "value": f"/trigger pranks set {value}"}}


def gen_staff():
    s = "@a[tag=clases_staff]"
    write(ADM / "menu.mcfunction", [
        tr("@s", {"text": "══ Pranks (staff) ══", "color": "light_purple", "bold": True}),
        tr("@s", [{"text": "[Solicitudes]", "color": "gold", "clickEvent": {"action": "run_command", "value": "/function clases:admin/pranks/solicitudes"}}, {"text": " "},
                  {"text": "[Reportes]", "color": "red", "clickEvent": {"action": "run_command", "value": "/function clases:admin/pranks/reportes"}}, {"text": " "},
                  {"text": "[Inmunes]", "color": "aqua", "clickEvent": {"action": "run_command", "value": "/function clases:admin/pranks/inmunes"}}]),
        tr("@s", [{"text": "[Viernes ON]", "color": "green", "clickEvent": {"action": "run_command", "value": "/function clases:admin/pranks/viernes_on"}}, {"text": " "},
                  {"text": "[Viernes OFF]", "color": "gray", "clickEvent": {"action": "run_command", "value": "/function clases:admin/pranks/viernes_off"}}, {"text": " "},
                  {"text": "[Cerrar inmunidades]", "color": "dark_aqua", "clickEvent": {"action": "run_command", "value": "/function clases:admin/pranks/cerrar_inmunidades"}}]),
        tr("@s", {"text": "Programar: 1) /data modify storage clases:pranks tmp set value {donde:\"...\",cuando:\"...\"}  2) /execute as <jugador> run function clases:admin/pranks/programar  3) tras recibir el pago: /execute as <jugador> run function clases:admin/pranks/aplicar", "color": "gray"}),
    ])
    write(ADM / "solicitudes.mcfunction", [
        "scoreboard objectives setdisplay sidebar prank_req",
        "tag @s add prank_viewer",
        tr("@s", {"text": "══ Solicitudes de cambio de prank (barra lateral: 1 pendiente, 2 programada; incluye jugadores desconectados) ══", "color": "gold"}),
        "execute unless entity @a[scores={prank_req=1..}] run " + tr("@s", {"text": "No hay solicitudes de jugadores conectados.", "color": "gray"}),
        "execute as @a[scores={prank_req=1..}] run function clases:admin/pranks/linea_solicitud",
        "tag @s remove prank_viewer",
    ])
    write(ADM / "linea_solicitud.mcfunction", [
        tr("@a[tag=prank_viewer]", [
            {"selector": "@s", "color": "yellow"}, {"text": ": P"}, {"score": {"name": "@s", "objective": "prank_lvl"}},
            {"text": " → P"}, {"score": {"name": "@s", "objective": "prank_req_to"}},
            {"text": " (multiplicador x"}, {"score": {"name": "@s", "objective": "prank_req_m"}}, {"text": ") estado "},
            {"score": {"name": "@s", "objective": "prank_req"}}, {"text": " [1 pend., 2 prog.] "},
            {"text": "[Programar]", "color": "gold", "clickEvent": {"action": "suggest_command", "value": "/execute as NOMBRE run function clases:admin/pranks/programar"}},
            {"text": " "},
            {"text": "[Aplicar]", "color": "green", "clickEvent": {"action": "suggest_command", "value": "/execute as NOMBRE run function clases:admin/pranks/aplicar"}},
            {"text": " "},
            {"text": "[Rechazar]", "color": "red", "clickEvent": {"action": "suggest_command", "value": "/execute as NOMBRE run function clases:admin/pranks/rechazar"}},
        ]),
    ])
    write(ADM / "programar.mcfunction", [
        "scoreboard players set #ok hcfg 1",
        f"execute unless score @s prank_req matches 1..2 run {tr(s, {'text': 'Ese jugador no tiene una solicitud de cambio.', 'color': 'red'})}",
        "execute unless score @s prank_req matches 1..2 run scoreboard players set #ok hcfg 0",
        f"execute unless data storage clases:pranks tmp.donde run {tr(s, {'text': 'Falta el lugar. Usa: /data modify storage clases:pranks tmp set value {donde:\"...\",cuando:\"...\"}', 'color': 'red'})}",
        "execute unless data storage clases:pranks tmp.donde run scoreboard players set #ok hcfg 0",
        f"execute unless data storage clases:pranks tmp.cuando run {tr(s, {'text': 'Falta la fecha/hora (campo cuando).', 'color': 'red'})}",
        "execute unless data storage clases:pranks tmp.cuando run scoreboard players set #ok hcfg 0",
        "execute if score #ok hcfg matches 1 run function clases:admin/pranks/programar_ok",
    ])
    write(ADM / "programar_ok.mcfunction", [
        "function clases:pranks/slot_guardar",
        "scoreboard players set @s prank_req 2",
        "data remove storage clases:pranks tmp",
        tr("@s", {"text": "El staff programó tu cambio de nivel de prank:", "color": "green", "bold": True}),
        "function clases:pranks/slot_mostrar",
        "function clases:pranks/costo_chat",
        "title @s title {\"text\":\"Cambio de prank programado\",\"color\":\"light_purple\"}",
        "title @s subtitle {\"text\":\"Revisa el chat o /trigger pranks set 4\",\"color\":\"gray\"}",
        "openguiscreen clases_pranks_estado_programada",
        tr(s, [{"text": "[Pranks] Programado para ", "color": "green"}, {"selector": "@s"}, {"text": "."}]),
    ])
    write(ADM / "aplicar.mcfunction", [
        "scoreboard players set #ok hcfg 1",
        f"execute unless score @s prank_req matches 1..2 run {tr(s, {'text': 'Ese jugador no tiene una solicitud de cambio.', 'color': 'red'})}",
        "execute unless score @s prank_req matches 1..2 run scoreboard players set #ok hcfg 0",
        "execute if score #ok hcfg matches 1 run function clases:admin/pranks/aplicar_ok",
    ])
    write(ADM / "aplicar_ok.mcfunction", [
        "scoreboard players operation @s prank_lvl = @s prank_req_to",
        "execute if score @s prank_req_vale matches 1 run scoreboard players add @s prank_vale 1",
        "execute if score @s prank_req_vale matches 1 run " + tr("@s", {"text": "Recibiste 1 vale de inmunidad. Úsalo hoy desde /trigger pranks.", "color": "aqua"}),
        "function clases:pranks/limpiar_solicitud",
        "function clases:pranks/insignia",
        tr("@s", {"text": "Tu nivel de prank fue cambiado.", "color": "green", "bold": True}),
        "function clases:pranks/ver_mi_nivel",
        tr(s, [{"text": "[Pranks] Cambio aplicado a ", "color": "green"}, {"selector": "@s"}, {"text": ": ahora P"}, {"score": {"name": "@s", "objective": "prank_lvl"}}, {"text": ". Verifica que el pago fue entregado."}]),
    ])
    write(ADM / "rechazar.mcfunction", [
        "scoreboard players set #ok hcfg 1",
        "execute unless score @s prank_req matches 1..2 run " + tr(s, {"text": "Ese jugador no tiene una solicitud de cambio.", "color": "red"}),
        "execute unless score @s prank_req matches 1..2 run scoreboard players set #ok hcfg 0",
        "execute if score #ok hcfg matches 1 run " + tr("@s", {"text": "El staff rechazó tu solicitud de cambio de nivel de prank.", "color": "red"}),
        "execute if score #ok hcfg matches 1 run " + tr(s, [{"text": "[Pranks] Solicitud rechazada de ", "color": "yellow"}, {"selector": "@s"}]),
        "execute if score #ok hcfg matches 1 run function clases:pranks/limpiar_solicitud",
    ])
    write(ADM / "viernes_on.mcfunction", ["scoreboard players set #viernes hcfg 1", tr("@a", {"text": "[Pranks] Hoy es viernes: se aceptan solicitudes de AUMENTO de nivel de prank.", "color": "light_purple"})])
    write(ADM / "viernes_off.mcfunction", ["scoreboard players set #viernes hcfg 0", tr("@a", {"text": "[Pranks] Se cerraron las solicitudes de aumento de nivel de prank.", "color": "light_purple"})])
    write(ADM / "cerrar_inmunidades.mcfunction", [
        "scoreboard players reset * prank_inm",
        tr("@a", {"text": "[Pranks] Terminaron todas las inmunidades de prank.", "color": "light_purple"}),
    ])
    write(ADM / "inmunes.mcfunction", [
        "execute unless entity @a[scores={prank_inm=1}] run " + tr("@s", {"text": "Nadie conectado tiene inmunidad activa.", "color": "gray"}),
        "execute if entity @a[scores={prank_inm=1}] run " + tr("@s", [{"text": "Inmunes conectados: ", "color": "aqua"}, {"selector": "@a[scores={prank_inm=1}]"}]),
    ])
    write(ADM / "reportes.mcfunction", [
        "scoreboard objectives setdisplay sidebar prank_rep_n",
        "execute unless entity @a[scores={prank_rep_n=1..}] run " + tr("@s", {"text": "No hay reportes de jugadores conectados (la barra lateral incluye desconectados).", "color": "gray"}),
        "execute if entity @a[scores={prank_rep_n=1..}] run " + tr("@s", [{"text": "Jugadores reportados: ", "color": "red"}, {"selector": "@a[scores={prank_rep_n=1..}]"}]),
    ])
    write(ADM / "limpiar_reportes.mcfunction", [
        "scoreboard players reset * prank_rep_n",
        "scoreboard objectives setdisplay sidebar",
        tr("@s", {"text": "Reportes de pranks reiniciados.", "color": "green"}),
    ])
    write(FUNC / "admin/instalar_pranks.mcfunction", [
        *[f"scoreboard objectives add {o} dummy" for o in (
            "prank_lvl", "prank_set", "prank_sel", "prank_req", "prank_req_to", "prank_req_t", "prank_req_m",
            "prank_req_vale", "prank_rid", "prank_vale", "prank_inm", "prank_rep_n", "prank_pid")],
        "scoreboard objectives add prank_rep trigger",
        "scoreboard objectives remove prank_consent",
        "scoreboard players set #menos1 hcfg -1",
        "execute unless score #viernes hcfg matches 0..1 run scoreboard players set #viernes hcfg 0",
    ])


def main():
    for d in (PR, ADM):
        if d.exists():
            shutil.rmtree(d)
    gen_teams()
    gen_descriptions()
    gen_slots()
    gen_requests()
    gen_staff()
    print("pranks generados:", sum(1 for _ in PR.glob("*.mcfunction")) + sum(1 for _ in ADM.glob("*.mcfunction")), "funciones")


if __name__ == "__main__":
    main()
