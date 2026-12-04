"""Genera las funciones del spawn y el botín por subclase. Uso: python3 tools/gen_spawn.py"""
import json
from pathlib import Path

DATA = Path(__file__).resolve().parents[1] / "src" / "data" / "clases"
FN = DATA / "functions"
L = []


def pos(x, y, z):
    return " ".join("~" if v == 0 else f"~{v}" for v in (x, y, z))


def fill(a, b, block, mode=""):
    L.append(f"fill {pos(*a)} {pos(*b)} minecraft:{block} {mode}".rstrip())


def put(x, y, z, block):
    L.append(f"setblock {pos(x, y, z)} minecraft:{block}")


def label(x, y, z, text, color):
    body = json.dumps({"text": text, "color": color, "bold": True}, ensure_ascii=False)
    L.append(f"summon minecraft:text_display {pos(x, y, z)} "
             f"{{text:'{body}',billboard:\"center\",Tags:[\"clases_spawn_label\"]}}")


def pavilion(cx, cz, height, accent):
    fill((cx - 4, -1, cz - 4), (cx + 4, -1, cz + 4), "polished_andesite")
    fill((cx - 2, -1, cz - 2), (cx + 2, -1, cz + 2), accent)
    for dx in (-4, 4):
        for dz in (-4, 4):
            fill((cx + dx, 0, cz + dz), (cx + dx, height - 1, cz + dz), "stripped_dark_oak_log")
    # Techo escalonado en tres niveles
    fill((cx - 5, height, cz - 5), (cx + 5, height, cz + 5), "dark_oak_planks")
    fill((cx - 3, height + 1, cz - 3), (cx + 3, height + 1, cz + 3), "dark_oak_planks")
    fill((cx - 1, height + 2, cz - 1), (cx + 1, height + 2, cz + 1), accent)
    for dx in (-3, 3):
        for dz in (-3, 3):
            put(cx + dx, height - 1, cz + dz, "lantern[hanging=true]")


def chest(x, z, facing, table, name, color):
    put(x, -1, z, "chiseled_stone_bricks")
    L.append(f"setblock {pos(x, 0, z)} lootr:lootr_chest[facing={facing}]")
    body = json.dumps({"text": name, "color": color}, ensure_ascii=False)
    L.append(f"data merge block {pos(x, 0, z)} {{LootTable:\"clases:lootr/{table}\",CustomName:'{body}'}}")


# Limpieza de restos anteriores
for kind, tag in (("marker", "clases_spawn_marker"), ("marker", "clases_top_marker"),
                  ("interaction", "clases_spawn_rtp"), ("text_display", "clases_spawn_label")):
    L.append(f"kill @e[type=minecraft:{kind},tag={tag}]")

# Terreno: despeja, cimienta y pavimenta (43x43)
fill((-21, 0, -21), (21, 11, 21), "air")
fill((-21, -3, -21), (21, -2, 21), "stone_bricks")
fill((-21, -1, -21), (21, -1, 21), "grass_block")
# Caminos y plaza
fill((-2, -1, -21), (2, -1, 21), "smooth_stone")
fill((-21, -1, -2), (21, -1, 2), "smooth_stone")
fill((-6, -1, -6), (6, -1, 6), "stone_bricks")
fill((-4, -1, -4), (4, -1, 4), "polished_andesite")
fill((-2, -1, -2), (2, -1, 2), "chiseled_stone_bricks")
put(0, -1, 0, "sea_lantern")
# Muro perimetral
for a, b in (((-21, 0, -21), (21, 0, -21)), ((-21, 0, 21), (21, 0, 21)),
             ((-21, 0, -20), (-21, 0, 20)), ((21, 0, -20), (21, 0, 20))):
    fill(a, b, "stone_brick_wall")
# Salidas del muro al final de cada camino
for s in (-21, 21):
    fill((-2, 0, s), (2, 0, s), "air")
    fill((s, 0, -2), (s, 0, 2), "air")
# Faroles de la plaza
for x in (-6, 6):
    for z in (-6, 6):
        fill((x, 0, z), (x, 2, z), "stone_brick_wall")
        put(x, 3, z, "lantern")
# Jardines con un árbol en cada diagonal
for sx in (-1, 1):
    for sz in (-1, 1):
        x, z = 15 * sx, 15 * sz
        fill((x - 2, 3, z - 2), (x + 2, 4, z + 2), "flowering_azalea_leaves[persistent=true]")
        fill((x - 1, 5, z - 1), (x + 1, 5, z + 1), "flowering_azalea_leaves[persistent=true]")
        fill((x, 0, z), (x, 4, z), "oak_log")
        for i, flower in enumerate(("poppy", "dandelion", "cornflower", "azure_bluet")):
            dx, dz = ((-3, 0), (3, 0), (0, -3), (0, 3))[i]
            put(x + dx, 0, z + dz, flower)
            put(8 * sx + (i % 2) * sx, 0, 8 * sz + (i // 2) * sz, flower)

# Norte: holograma. Este: RTP. Sur: cofre de subclase. Oeste: cofre universal.
pavilion(0, -14, 8, "yellow_terracotta")
pavilion(14, 0, 5, "light_blue_terracotta")
pavilion(0, 14, 5, "purple_terracotta")
pavilion(-14, 0, 5, "orange_terracotta")

label(0, 6, -14, "Top del spawn", "gold")
L.append(f"summon minecraft:marker {pos(0, 5, -14)} {{Tags:[\"clases_top_marker\"]}}")

put(14, 0, 0, "gold_block")
L.append(f"summon minecraft:interaction {pos(14, 0, 0)} "
         "{width:1.1f,height:1.1f,response:1b,Tags:[\"clases_spawn_rtp\"]}")
label(14, 2, 0, "Teletransporte aleatorio", "aqua")

chest(0, 14, "north", "subclase", "Cofre de subclase", "light_purple")
label(0, 2, 14, "Cofre de subclase (elige tu subclase antes de abrirlo)", "light_purple")

chest(-14, 0, "east", "inicio", "Caja inicial", "gold")
label(-14, 2, 0, "Cofre universal", "gold")

L.append(f"setworldspawn {pos(0, 0, 0)}")
L.append("gamerule spawnRadius 0")
L.append(f"summon minecraft:marker {pos(0, 0, 0)} {{Tags:[\"clases_spawn_marker\"]}}")
L.append("tp @s ~ ~ ~")
L.append('tellraw @s {"text":"Spawn generado.","color":"green"}')
L.append("function clases:admin/spawn/claim_public")
L.append("function clases:top/holo_actualizar")

spawn = FN / "admin" / "spawn"
(spawn / "generar_overworld.mcfunction").write_text("\n".join(L) + "\n", encoding="utf-8")

confirm = [
    {"text": "El generador BORRA todo en 43x43 bloques (3 hacia abajo, 12 hacia arriba) alrededor de ti. ", "color": "red"},
    {"text": "[Confirmar]", "color": "green", "bold": True,
     "clickEvent": {"action": "run_command", "value": "/function clases:admin/spawn/confirmar"}},
]
(spawn / "generar.mcfunction").write_text(
    "tellraw @s " + json.dumps(confirm, ensure_ascii=False) + "\n", encoding="utf-8")
(spawn / "confirmar.mcfunction").write_text(
    'execute unless dimension minecraft:overworld run tellraw @s {"text":"Debes ejecutar este comando en el Overworld.","color":"red"}\n'
    "execute if dimension minecraft:overworld align xyz positioned ~0.5 ~ ~0.5 run function clases:admin/spawn/generar_overworld\n",
    encoding="utf-8")

# Holograma rotativo. Se ejecuta como un jugador cercano, en la posición del marcador.
(FN / "top" / "holo_actualizar.mcfunction").write_text(
    "execute at @e[type=minecraft:marker,tag=clases_top_marker,limit=1] as @p[distance=..64] "
    "at @e[type=minecraft:marker,tag=clases_top_marker,limit=1] run function clases:top/holo_mostrar\n",
    encoding="utf-8")
boards = ("nivel_general", "cl_constructor", "cl_luchador", "cl_roleador",
          "cl_tecnico", "cl_casual", "cl_terreneitor")
show = ["eh delete top_spawn"] + [
    f"execute if score #slot top_slot matches {i} run eh createscoreboard top_spawn {obj} 10 30 gold"
    for i, obj in enumerate(boards)]
(FN / "top" / "holo_mostrar.mcfunction").write_text("\n".join(show) + "\n", encoding="utf-8")
(FN / "top" / "rotar.mcfunction").write_text(
    "scoreboard players set #top_timer hcfg 0\n"
    "scoreboard players add #slot top_slot 1\n"
    "execute if score #slot top_slot matches 7.. run scoreboard players set #slot top_slot 0\n"
    "function clases:top/holo_actualizar\n", encoding="utf-8")

# Botín por subclase: une los pools de las 39 tablas (cada pool ya exige su etiqueta).
loot = DATA / "loot_tables" / "lootr"
pools = []
for table in sorted(loot.glob("*.json")):
    if table.stem not in ("inicio", "subclase"):
        pools += json.loads(table.read_text(encoding="utf-8"))["pools"]
(loot / "subclase.json").write_text(
    json.dumps({"type": "minecraft:chest", "pools": pools}, indent=2, ensure_ascii=False) + "\n",
    encoding="utf-8")
