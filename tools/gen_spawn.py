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
                  ("interaction", "clases_spawn_rtp"), ("text_display", "clases_spawn_label"),
                  ("marker", "clases_rtp_button")):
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
# Cada esquina es distinta
def tree(x, z, log, leaves):
    fill((x - 2, 3, z - 2), (x + 2, 4, z + 2), leaves + "[persistent=true]")
    fill((x - 1, 5, z - 1), (x + 1, 5, z + 1), leaves + "[persistent=true]")
    fill((x, 0, z), (x, 4, z), log)


# Noroeste: estanque con cerezo y banca
fill((-17, -1, -17), (-9, -1, -9), "mossy_cobblestone")
fill((-16, -1, -16), (-10, -1, -10), "water")
for x, z in ((-15, -14), (-12, -11), (-11, -15), (-14, -11)):
    put(x, 0, z, "lily_pad")
put(-13, -1, -13, "sea_lantern")
tree(-18, -18, "cherry_log", "cherry_leaves")
for x in (-14, -13, -12):
    put(x, 0, -8, "spruce_stairs[facing=south]")
for x, z in ((-18, -10), (-8, -16), (-19, -13), (-8, -9)):
    put(x, 0, z, "pink_tulip")

# Noreste: huerto con cerca, pacas y espantapájaros
fill((9, 0, -17), (17, 0, -9), "oak_fence")
fill((10, 0, -16), (16, 0, -10), "air")
fill((13, 0, -9), (13, 0, -9), "air")
fill((10, -1, -16), (16, -1, -10), "farmland[moisture=7]")
fill((10, -1, -13), (16, -1, -13), "water")
fill((10, 0, -16), (16, 0, -14), "wheat[age=7]")
fill((10, 0, -12), (12, 0, -10), "carrots[age=7]")
fill((14, 0, -12), (16, 0, -10), "potatoes[age=7]")
put(18, 0, -18, "hay_block")
put(18, 1, -18, "hay_block")
put(17, 0, -18, "hay_block")
put(18, 0, -16, "composter")
put(8, 0, -18, "oak_fence")
put(8, 1, -18, "hay_block")
put(8, 2, -18, "carved_pumpkin[facing=south]")

# Suroeste: campamento con fogata, troncos para sentarse y tienda
fill((-17, -1, 9), (-9, -1, 17), "coarse_dirt")
put(-13, 0, 13, "campfire[lit=true]")
fill((-14, 0, 10), (-12, 0, 10), "spruce_log[axis=x]")
fill((-14, 0, 16), (-12, 0, 16), "spruce_log[axis=x]")
fill((-10, 0, 12), (-10, 0, 14), "spruce_log[axis=z]")
for z in (12, 13, 14):
    put(-18, 0, z, "red_wool")
    put(-16, 0, z, "red_wool")
    put(-18, 1, z, "red_wool")
    put(-16, 1, z, "red_wool")
    put(-17, 2, z, "white_wool")
put(-18, 0, 16, "barrel[facing=up]")
tree(-17, 18, "spruce_log", "spruce_leaves")
tree(-9, 18, "spruce_log", "spruce_leaves")

# Sureste: puesto de mercado y pozo
for x in (10, 16):
    for z in (10, 13):
        fill((x, 0, z), (x, 2, z), "oak_fence")
for x in range(10, 17):
    fill((x, 3, 10), (x, 3, 13), "red_wool" if x % 2 == 0 else "white_wool")
fill((11, 0, 10), (15, 0, 10), "barrel[facing=up]")
put(12, 1, 10, "potted_red_mushroom")
put(14, 1, 10, "potted_cactus")
put(11, 0, 12, "melon")
put(15, 0, 12, "pumpkin")
fill((14, 0, 15), (16, 0, 17), "cobblestone")
put(15, -1, 16, "water")
put(15, 0, 16, "air")
for x in (14, 16):
    for z in (15, 17):
        fill((x, 1, z), (x, 2, z), "oak_fence")
fill((14, 3, 15), (16, 3, 17), "spruce_slab")
tree(18, 9, "birch_log", "birch_leaves")

# Bancas y macetas junto a los caminos
for s in (-1, 1):
    put(3, 0, 8 * s, "oak_stairs[facing=east]")
    put(-3, 0, 8 * s, "oak_stairs[facing=west]")
    put(8 * s, 0, 3, "oak_stairs[facing=south]")
    put(8 * s, 0, -3, "oak_stairs[facing=north]")
    put(3, 0, 6 * s, "potted_blue_orchid")
    put(-3, 0, 6 * s, "potted_allium")

# Norte: holograma. Este: RTP. Sur: cofre de subclase. Oeste: cofre universal.
pavilion(0, -14, 8, "yellow_terracotta")
pavilion(14, 0, 5, "light_blue_terracotta")
pavilion(0, 14, 5, "purple_terracotta")
pavilion(-14, 0, 5, "orange_terracotta")

L.append(f"summon minecraft:marker {pos(0, 5, -14)} {{Tags:[\"clases_top_marker\"]}}")

put(14, 0, 0, "gold_block")
put(14, 1, 0, "polished_blackstone_button[face=floor,facing=west]")
L.append(f"summon minecraft:marker {pos(14, 1, 0)} {{Tags:[\"clases_rtp_button\"]}}")
fill((17, 0, -2), (17, 3, 2), "crying_obsidian")
fill((17, 0, -1), (17, 2, 1), "purple_stained_glass")
for z in (-2, 2):
    put(17, 4, z, "end_rod")
label(14, 3, 0, "▼ Presiona el botón: teletransporte aleatorio ▼", "aqua")

chest(0, 14, "north", "subclase", "Cofre de subclase", "light_purple")
label(0, 2, 14, "Cofre de subclase (elige tu subclase antes de abrirlo)", "light_purple")

chest(-14, 0, "east", "inicio", "Caja inicial", "gold")
label(-14, 2, 0, "Cofre universal", "gold")

L.append(f"setworldspawn {pos(0, 0, 0)}")
L.append("gamerule spawnRadius 0")
L.append(f"summon minecraft:marker {pos(0, 0, 0)} {{Tags:[\"clases_spawn_marker\"]}}")
L.append('tellraw @s {"text":"Spawn generado.","color":"green"}')
L.append("function clases:admin/spawn/claim_public")
L.append("function clases:top/holo_crear")
L.append("tp @s ~ ~ ~")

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

# Tablas de líderes. El mod crea cada una donde está el jugador, así que se le lleva al pabellón.
BOARDS = (("nivel_general", "general", "Top general"), ("cl_constructor", "constructor", "Top Constructor"),
          ("cl_luchador", "luchador", "Top Luchador"), ("cl_roleador", "roleador", "Top Roleador"),
          ("cl_tecnico", "tecnico", "Top Técnico"), ("cl_casual", "casual", "Top Casual"),
          ("cl_terreneitor", "terreneitor", "Top Terreneitor"))
# Se usan tablas "fixed" (text_display): no se ven a través de bloques, así que las
# ocultas se guardan bajo el piso, dentro del rango de 32 bloques para que el mod las redibuje.
HIDE = 8
make = ["eh delete top_spawn"] + [f"eh delete top_spawn_{i}" for i in range(7)]
# La posición sale del centro del spawn; el jugador mira al norte para que la tabla mire al centro.
make.append("execute at @e[type=minecraft:marker,tag=clases_spawn_marker,limit=1] positioned ~ ~6 ~-14 "
            "run kill @e[type=minecraft:text_display,tag=clases_spawn_label,distance=..1]")
make.append("execute at @e[type=minecraft:marker,tag=clases_spawn_marker,limit=1] run tp @s ~ ~3.5 ~-14 180 0")
for i, (objective, key, _) in enumerate(BOARDS):
    make.append(f"eh createscoreboard fixed top_spawn_{i} {objective} 10 30 omni_{key}")
    # Respaldo si falta el tema; si la tabla ya existe, este comando no hace nada.
    make.append(f"eh createscoreboard fixed top_spawn_{i} {objective} 10 30 gold")
make += [f"eh movevertical top_spawn_{i} down {HIDE}" for i in range(1, 7)]
make += ["execute at @e[type=minecraft:marker,tag=clases_spawn_marker,limit=1] run tp @s ~ ~ ~",
         "scoreboard players set #slot top_slot 0", "scoreboard players set #top_timer hcfg 0"]
(FN / "top" / "holo_crear.mcfunction").write_text("\n".join(make) + "\n", encoding="utf-8")

turn = ["scoreboard players set #top_timer hcfg 0",
        "scoreboard players add #slot top_slot 1",
        "execute if score #slot top_slot matches 7.. run scoreboard players set #slot top_slot 0"]
for i in range(7):
    turn.append(f"execute if score #slot top_slot matches {i} run eh movevertical top_spawn_{(i - 1) % 7} down {HIDE}")
    turn.append(f"execute if score #slot top_slot matches {i} run eh movevertical top_spawn_{i} up {HIDE}")
(FN / "top" / "rotar.mcfunction").write_text("\n".join(turn) + "\n", encoding="utf-8")

themes = {f"omni_{key}": {"header": f"&6&l{title}", "player": "&e{rank}. &f{player} &7- &6{score}",
                          "empty": "&7Sin datos"} for _, key, title in BOARDS}
(Path(__file__).resolve().parents[1] / "docs" / "temas_holograma.md").write_text(
    "# Temas para las tablas del spawn\n\nContenido de `config/eliteholograms/scoreboard_themes.json`:\n\n```json\n"
    + json.dumps({"defaultTheme": "default", "themes": themes}, indent=2, ensure_ascii=False) + "\n```\n",
    encoding="utf-8")

# Botón de teletransporte: se dispara una vez por pulsación, para el jugador más cercano.
(spawn / "boton.mcfunction").write_text(
    "execute if block ~ ~ ~ minecraft:polished_blackstone_button[powered=true] unless score #rtp_pressed hcfg matches 1 "
    "as @p[distance=..6] at @s run function clases:admin/spawn/rtp\n"
    "execute if block ~ ~ ~ minecraft:polished_blackstone_button[powered=true] run scoreboard players set #rtp_pressed hcfg 1\n"
    "execute unless block ~ ~ ~ minecraft:polished_blackstone_button[powered=true] run scoreboard players set #rtp_pressed hcfg 0\n",
    encoding="utf-8")

# Botín por subclase: los pools de las 39 tablas, algo mejorados, más un extra único.
def item(name, low, high=None, chance=None, conditions=()):
    entry = {"type": "minecraft:item", "name": f"minecraft:{name}"}
    if high:
        entry["functions"] = [{"function": "minecraft:set_count",
                               "count": {"type": "minecraft:uniform", "min": low, "max": high}}]
    conditions = list(conditions)
    if chance:
        conditions.append({"condition": "minecraft:random_chance", "chance": chance})
    return {"rolls": 1, "entries": [entry], **({"conditions": conditions} if conditions else {})}


loot = DATA / "loot_tables" / "lootr"
pools, tags = [], []
for table in sorted(loot.glob("*.json")):
    if table.stem in ("inicio", "subclase"):
        continue
    for pool in json.loads(table.read_text(encoding="utf-8"))["pools"]:
        # El equipo de hierro de la subclase pasa de 50% a garantizado.
        pool["conditions"] = [c for c in pool["conditions"] if c["condition"] != "minecraft:random_chance"]
        pools.append(pool)
    tags.append({"condition": "minecraft:entity_properties", "entity": "this",
                 "predicate": {"type": "minecraft:player", "nbt": f'{{Tags:["sub_{table.stem}"]}}'}})
has_sub = [{"condition": "minecraft:any_of", "terms": tags}]
pools += [item("iron_ingot", 3, 6, conditions=has_sub), item("golden_carrot", 4, 6, conditions=has_sub),
          item("experience_bottle", 3, 5, conditions=has_sub), item("diamond", 1, chance=0.25, conditions=has_sub)]
(loot / "subclase.json").write_text(
    json.dumps({"type": "minecraft:chest", "pools": pools}, indent=2, ensure_ascii=False) + "\n",
    encoding="utf-8")

# Cofre universal: lo básico, en cantidades fijas.
start = [item("crafting_table", 1), item("furnace", 1), item("stone_pickaxe", 1), item("stone_axe", 1),
         item("stone_sword", 1), item("bread", 8, 8), item("torch", 16, 16), item("oak_log", 8, 8),
         item("white_bed", 1)]
(loot / "inicio.json").write_text(json.dumps({"type": "minecraft:chest", "pools": start}, indent=2) + "\n",
                                  encoding="utf-8")
