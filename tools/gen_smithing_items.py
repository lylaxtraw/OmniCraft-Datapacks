#!/usr/bin/env python3
"""Genera src/data/specialities/tags/items/smithing_items.json.

Skill Proficiencies solo da XP de Herreria (y devuelve materiales) cuando el resultado de un
crafteo esta en este tag, o es una armadura con durabilidad. Aqui listamos casi todo lo
crafteable de vanilla y de varios mods del servidor.

Se EXCLUYEN los items de compresion (bloques, lingotes, pepitas, gemas, fardos, cajas):
si el crafteo devolviera ingredientes ahi se podria duplicar material
(bloque -> 9 lingotes -> bloque ...).

Todos los ids llevan required:false, asi que uno inexistente se ignora sin error.
Los ids de mods salen de tools/smithing_mod_items.json (resultados de recetas de crafteo
extraidos de los jars).
"""
import json
import os
import re

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "..", "src", "data", "specialities", "tags", "items", "smithing_items.json")
MODS = os.path.join(HERE, "smithing_mod_items.json")

COLORS = ["white", "orange", "magenta", "light_blue", "yellow", "lime", "pink", "gray",
          "light_gray", "cyan", "purple", "blue", "brown", "green", "red", "black"]
WOODS = ["oak", "spruce", "birch", "jungle", "acacia", "dark_oak", "mangrove", "cherry", "crimson", "warped"]

vanilla = []


def add(*ids):
    vanilla.extend(i if ":" in i else "minecraft:" + i for i in ids)


for m in ["wooden", "stone", "iron", "golden", "diamond"]:
    for t in ["sword", "pickaxe", "axe", "shovel", "hoe"]:
        add(f"{m}_{t}")
for m in ["leather", "chainmail", "iron", "golden", "diamond"]:
    for t in ["helmet", "chestplate", "leggings", "boots"]:
        add(f"{m}_{t}")
add("turtle_helmet", "shield", "bow", "crossbow", "fishing_rod", "carrot_on_a_stick",
    "warped_fungus_on_a_stick", "flint_and_steel", "shears", "brush", "spyglass", "compass",
    "recovery_compass", "clock", "bucket", "lead", "arrow", "spectral_arrow", "tipped_arrow",
    "firework_rocket", "firework_star")

for w in WOODS:
    add(f"{w}_planks", f"{w}_stairs", f"{w}_slab", f"{w}_fence", f"{w}_fence_gate", f"{w}_door",
        f"{w}_trapdoor", f"{w}_pressure_plate", f"{w}_button", f"{w}_sign", f"{w}_hanging_sign")
    if w in ("crimson", "warped"):
        add(f"stripped_{w}_stem", f"stripped_{w}_hyphae")
    else:
        add(f"{w}_boat", f"{w}_chest_boat", f"stripped_{w}_log", f"stripped_{w}_wood")
add("bamboo_planks", "bamboo_mosaic", "bamboo_stairs", "bamboo_mosaic_stairs", "bamboo_slab",
    "bamboo_mosaic_slab", "bamboo_fence", "bamboo_fence_gate", "bamboo_door", "bamboo_trapdoor",
    "bamboo_pressure_plate", "bamboo_button", "bamboo_sign", "bamboo_hanging_sign", "bamboo_raft",
    "bamboo_chest_raft")

add("stick", "bowl", "chest", "trapped_chest", "barrel", "crafting_table", "ladder", "scaffolding",
    "lectern", "bookshelf", "chiseled_bookshelf", "composter", "loom", "cartography_table",
    "fletching_table", "smithing_table", "jukebox", "note_block", "campfire", "soul_campfire",
    "lantern", "soul_lantern", "torch", "soul_torch", "item_frame", "glow_item_frame", "painting",
    "armor_stand", "cauldron", "flower_pot", "decorated_pot", "grindstone", "stonecutter",
    "blast_furnace", "furnace", "smoker", "anvil", "beacon", "enchanting_table", "brewing_stand",
    "tripwire_hook", "target", "lightning_rod", "bell", "conduit", "respawn_anchor", "lodestone",
    "beehive", "ender_chest", "dispenser", "dropper", "hopper", "observer", "piston", "sticky_piston",
    "tnt", "minecart", "chest_minecart", "furnace_minecart", "hopper_minecart", "tnt_minecart", "rail",
    "powered_rail", "detector_rail", "activator_rail", "repeater", "comparator", "redstone_torch",
    "redstone_lamp", "daylight_detector", "lever", "stone_button", "polished_blackstone_button",
    "stone_pressure_plate", "polished_blackstone_pressure_plate", "light_weighted_pressure_plate",
    "heavy_weighted_pressure_plate", "iron_door", "iron_trapdoor", "iron_bars", "chain",
    "glass_bottle", "glass", "glass_pane", "tinted_glass", "sea_lantern", "glowstone", "magma_block",
    "jack_o_lantern", "paper", "book", "writable_book", "map", "name_tag", "fire_charge", "sugar",
    "bread", "cake", "cookie", "pumpkin_pie", "mushroom_stew", "rabbit_stew", "beetroot_soup",
    "suspicious_stew", "golden_apple", "golden_carrot", "glistering_melon_slice", "honey_bottle",
    "fermented_spider_eye", "magma_cream", "blaze_powder", "ender_eye", "bundle", "candle")

for c in COLORS:
    add(f"{c}_wool", f"{c}_carpet", f"{c}_bed", f"{c}_banner", f"{c}_terracotta", f"{c}_stained_glass",
        f"{c}_stained_glass_pane", f"{c}_concrete_powder", f"{c}_shulker_box", f"{c}_candle")

STAIR_SLAB = ["cobblestone", "mossy_cobblestone", "stone", "smooth_stone", "stone_brick", "mossy_stone_brick",
              "sandstone", "smooth_sandstone", "red_sandstone", "smooth_red_sandstone", "brick", "mud_brick",
              "nether_brick", "red_nether_brick", "end_stone_brick", "granite", "polished_granite", "diorite",
              "polished_diorite", "andesite", "polished_andesite", "cobbled_deepslate", "polished_deepslate",
              "deepslate_brick", "deepslate_tile", "blackstone", "polished_blackstone",
              "polished_blackstone_brick", "prismarine", "prismarine_brick", "dark_prismarine", "quartz",
              "smooth_quartz", "purpur", "cut_sandstone", "cut_red_sandstone", "cut_copper",
              "exposed_cut_copper", "weathered_cut_copper", "oxidized_cut_copper", "waxed_cut_copper"]
for s in STAIR_SLAB:
    add(f"{s}_stairs", f"{s}_slab")
for s in ["cobblestone", "mossy_cobblestone", "stone_brick", "mossy_stone_brick", "sandstone", "red_sandstone",
          "brick", "mud_brick", "nether_brick", "red_nether_brick", "end_stone_brick", "granite", "diorite",
          "andesite", "cobbled_deepslate", "polished_deepslate", "deepslate_brick", "deepslate_tile",
          "blackstone", "polished_blackstone", "polished_blackstone_brick", "prismarine"]:
    add(f"{s}_wall")
add("stone_bricks", "mossy_stone_bricks", "chiseled_stone_bricks", "bricks", "mud_bricks", "packed_mud",
    "nether_bricks", "red_nether_bricks", "chiseled_nether_bricks", "end_stone_bricks", "polished_granite",
    "polished_diorite", "polished_andesite", "polished_deepslate", "deepslate_bricks", "deepslate_tiles",
    "chiseled_deepslate", "polished_blackstone", "polished_blackstone_bricks", "chiseled_polished_blackstone",
    "chiseled_sandstone", "chiseled_red_sandstone", "cut_sandstone", "cut_red_sandstone", "smooth_sandstone",
    "prismarine_bricks", "dark_prismarine", "chiseled_quartz_block", "quartz_bricks", "quartz_pillar",
    "quartz_block", "purpur_block", "purpur_pillar", "sandstone", "red_sandstone", "andesite", "diorite",
    "granite", "coarse_dirt", "mossy_cobblestone", "mossy_stone_bricks", "cut_copper", "exposed_cut_copper",
    "weathered_cut_copper", "oxidized_cut_copper", "waxed_cut_copper", "snow_block", "clay", "dripstone_block",
    "moss_carpet", "stone", "smooth_stone")

# Compresion: se descarta para evitar duplicar materiales con la devolucion de ingredientes
LOOP = re.compile(r"(_ingot|_nugget|_shard|_crate|_bale|_bag|_sack|_dust)$|^[^:]+:raw_")
LOOP_BLOCK = re.compile(
    r"(iron|gold|copper|diamond|emerald|lapis|redstone|coal|netherite|charcoal|bone|slime|hay|dried_kelp|"
    r"honey|silver|bronze|steel|electrum|bort|ruby|sapphire|topaz|citrine|alexandrite|ammolite|carnelian|"
    r"heliodor|iolite|kyanite|moldavite|peridot|turquoise|rose_quartz|raw_[a-z_]+)_block$")


def reversible(item):
    name = item.split(":")[1]
    if LOOP.search(item):
        return True
    if re.match(r"(waxed_)?(exposed_|weathered_|oxidized_)?copper_block$", name):
        return True
    return bool(LOOP_BLOCK.search(item))


values = []
seen = set()


def push(i):
    if i not in seen:
        seen.add(i)
        values.append({"id": i, "required": False})


for t in ["#specialities:weapons", "#minecraft:pickaxes", "#minecraft:axes", "#minecraft:shovels",
          "#minecraft:hoes", "#forge:tools", "#forge:armors"]:
    push(t)
push("minecraft:shield")
push("silentgear:shield")

for i in vanilla:
    if not reversible(i):
        push(i)

if os.path.exists(MODS):
    with open(MODS) as f:
        for ids in json.load(f).values():
            for i in ids:
                if not reversible(i):
                    push(i)

os.makedirs(os.path.dirname(OUT), exist_ok=True)
with open(OUT, "w") as f:
    json.dump({"replace": False, "values": values}, f, indent=1)
    f.write("\n")
print(f"smithing_items: {len(values)} entradas")
