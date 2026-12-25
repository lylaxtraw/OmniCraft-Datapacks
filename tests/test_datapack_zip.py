import json
import re
import unittest
import zipfile
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
ARCHIVE = ROOT / "custom.zip"


class DatapackArchiveTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.zip_file = zipfile.ZipFile(ARCHIVE)
        cls.names = cls.zip_file.namelist()
        cls.files = {name for name in cls.names if not name.endswith("/")}

    @classmethod
    def tearDownClass(cls):
        cls.zip_file.close()

    def test_navegacion_usa_st_cur(self):
        base = "data/clases/functions/menu/"
        for n in ("skilltree_next", "skilltree_previous", "perks_next", "perks_previous"):
            txt = self.zip_file.read(base + n + ".mcfunction").decode()
            self.assertIn("if score @s st_cur matches", txt, n)
            self.assertIn("operation @s st_cur", txt, n)

    def test_nombres_faccion_aplicados(self):
        load = self.zip_file.read("data/clases/functions/load.mcfunction").decode()
        self.assertIn("function clases:admin/faccion/aplicar_nombres", load)
        self.assertIn("objectives add st_cur", load)
        ap = self.zip_file.read("data/clases/functions/admin/faccion/aplicar_nombres.mcfunction").decode()
        self.assertIn("team modify fac_c_01 prefix", ap)

    def test_xp_sin_limite_y_casual_por_nivel(self):
        import json
        for c in ("cl_casual", "cl_constructor", "cl_luchador", "cl_roleador", "cl_tecnico", "cl_terreneitor"):
            d = json.loads(self.zip_file.read(f"data/clases/puffish_skills/categories/{c}/experience.json"))
            self.assertNotIn("level_limit", d, c)
            self.assertEqual(d["experience_per_level"]["type"], "expression", c)
        seg = self.zip_file.read("data/clases/functions/perks/casual/segundo.mcfunction").decode()
        self.assertIn("casual_picks = @s cl_casual", seg)
        self.assertIn("casual_vida matches 40 ", seg)
        self.assertNotIn("/= #10", seg)

    def test_rtp_trigger_para_todos(self):
        tick = self.zip_file.read("data/clases/functions/tick.mcfunction").decode()
        self.assertIn("scoreboard players enable @a rtp", tick)
        load = self.zip_file.read("data/clases/functions/load.mcfunction").decode()
        self.assertIn("objectives add rtp trigger", load)

    def test_only_delivery_zip_is_at_repository_root(self):
        self.assertEqual(list(ROOT.glob("*.zip")), [ARCHIVE])

    def test_archive_has_valid_crc_unique_paths_and_datapack_layout(self):
        self.assertIsNone(self.zip_file.testzip())
        self.assertEqual(len(self.names), len(set(self.names)))
        self.assertIn("pack.mcmeta", self.files)
        self.assertTrue(any(name.startswith("data/") for name in self.files))
        unexpected = sorted(
            name
            for name in self.files
            if name != "pack.mcmeta" and not name.startswith("data/")
        )
        self.assertEqual(unexpected, [])

    def test_all_json_is_valid_and_targets_minecraft_1_20_1(self):
        for name in sorted(self.files):
            if name.endswith(".json"):
                with self.subTest(path=name):
                    json.loads(self.zip_file.read(name))

        metadata = json.loads(self.zip_file.read("pack.mcmeta"))
        self.assertEqual(metadata["pack"]["pack_format"], 15)

    def test_rtp_uses_supported_random_predicates_and_four_zones(self):
        function_path = "data/clases/functions/admin/spawn/rtp.mcfunction"
        function = self.zip_file.read(function_path).decode("utf-8")
        self.assertNotIn("scoreboard players random", function)
        self.assertEqual(function.count("run spreadplayers"), 4)
        self.assertIn("positioned ~500500 ~ ~", function)
        self.assertIn("positioned ~-500500 ~ ~", function)
        self.assertIn("positioned ~ ~ ~500500", function)
        self.assertIn("positioned ~ ~ ~-500500", function)

        for name in ("quarter", "third", "half"):
            path = f"data/clases/predicates/rtp/{name}.json"
            with self.subTest(predicate=path):
                predicate = json.loads(self.zip_file.read(path))
                self.assertEqual(predicate["condition"], "minecraft:random_chance")
                self.assertGreater(predicate["chance"], 0)
                self.assertLess(predicate["chance"], 1)

    def test_internal_function_calls_resolve_to_datapack_files(self):
        call_pattern = re.compile(
            r"(?:^|\s)(?:function|schedule function)\s+"
            r"([a-z0-9_.-]+:[a-z0-9_./-]+)"
        )
        missing = []

        for name in sorted(self.files):
            if not name.endswith(".mcfunction"):
                continue
            text = self.zip_file.read(name).decode("utf-8")
            for line_number, line in enumerate(text.splitlines(), 1):
                match = call_pattern.search(line)
                if match is None:
                    continue
                namespace, path = match.group(1).split(":", 1)
                if namespace == "clases":
                    target = f"data/{namespace}/functions/{path}.mcfunction"
                    if target not in self.files:
                        missing.append(f"{name}:{line_number}: {match.group(1)}")

        self.assertEqual(missing, [])

    def test_initial_lootr_table_uses_registered_vanilla_items(self):
        path = "data/clases/loot_tables/lootr/inicio.json"
        table = json.loads(self.zip_file.read(path))
        item_names = []

        def collect_items(value):
            if isinstance(value, dict):
                if value.get("type") == "minecraft:item":
                    item_names.append(value["name"])
                for child in value.values():
                    collect_items(child)
            elif isinstance(value, list):
                for child in value:
                    collect_items(child)

        collect_items(table)
        self.assertTrue(item_names)
        self.assertTrue(all(name.startswith("minecraft:") for name in item_names))
        self.assertNotIn("irons_spellbooks:wisewood_planks", item_names)

    def test_internal_flags_do_not_appear_in_leaderboards(self):
        pattern = re.compile(r"scoreboard players (?:set|add) #\S+ (?:nivel_general|cl_\w+)\b")
        found = [
            name
            for name in sorted(self.files)
            if name.endswith(".mcfunction")
            and pattern.search(self.zip_file.read(name).decode("utf-8"))
        ]
        self.assertEqual(found, [])

    def _all_functions(self):
        return {
            name: self.zip_file.read(name).decode("utf-8")
            for name in self.files
            if name.startswith("data/clases/functions/") and name.endswith(".mcfunction")
        }

    def test_old_safe_prank_system_is_gone(self):
        functions = self._all_functions()
        for old in ("activar", "desactivar", "celebrar"):
            self.assertNotIn(f"data/clases/functions/pranks/{old}.mcfunction", functions)
        offenders = [
            name for name, text in functions.items()
            if "prank_consent" in text and not name.endswith("admin/instalar_pranks.mcfunction")
        ]
        self.assertEqual(offenders, [])

    def test_prank_function_references_resolve_and_objectives_exist(self):
        functions = self._all_functions()
        for name, text in functions.items():
            for target in re.findall(r"function clases:([\w/]+)", text):
                with self.subTest(source=name, target=target):
                    self.assertIn(f"data/clases/functions/{target}.mcfunction", functions)
        defined = set()
        for text in functions.values():
            defined.update(re.findall(r"scoreboard objectives add (\w+)", text))
        used = set()
        for name, text in functions.items():
            if "/pranks/" in name or name.endswith("tick.mcfunction"):
                used.update(re.findall(r"\bscore @s (prank_\w+)", text))
                used.update(re.findall(r"\"objective\":\"(prank_\w+)\"", text))
                used.update(re.findall(r"scores=\{(prank_\w+)=", text))
        self.assertTrue(used)
        self.assertEqual(sorted(used - defined), [])

    def test_prank_badge_teams_are_complete_and_reversible(self):
        functions = self._all_functions()
        base = "data/clases/functions/pranks/"
        created = re.findall(r"^team add (\S+)$", functions[base + "crear_teams.mcfunction"], re.M)
        self.assertEqual(len(created), 7 * 104)
        self.assertEqual(len(created), len(set(created)))
        self.assertTrue(all(len(name) <= 16 for name in created))
        for line in functions[base + "crear_teams.mcfunction"].splitlines():
            if " prefix " in line:
                prefix = json.loads(line.split(" prefix ", 1)[1])
                self.assertTrue(prefix[0]["text"].startswith("[P"))
        strip = dict(re.findall(r"team=(\S+)\] run team join (\S+) @s", functions[base + "quitar_insignia.mcfunction"]))
        self.assertEqual(len(strip), 7 * 103)
        for level in range(7):
            put = dict(re.findall(r"team=(\S*)\] run team join (\S+) @s", functions[base + f"poner_{level}.mcfunction"]))
            self.assertEqual(len(put), 104)
            for original, variant in put.items():
                self.assertIn(variant, created)
                if original:
                    self.assertEqual(strip[variant], original)

    def test_team_changes_refresh_the_prank_badge(self):
        functions = self._all_functions()
        for rel in ("afk/activar_nuevo", "afk/desactivar_activo", "admin/faccion/actualizar",
                    "reset/todo", "menu/elegir_clase_casual", "menu/elegir_clase_constructor"):
            with self.subTest(function=rel):
                self.assertIn("function clases:pranks/insignia",
                              functions[f"data/clases/functions/{rel}.mcfunction"])

    def test_prank_costs_and_friday_rule(self):
        functions = self._all_functions()
        up = functions["data/clases/functions/pranks/costo_aumento.mcfunction"]
        for base in (3, 10, 20, 20, 10, 32):
            self.assertIn(f"scoreboard players set #c hcfg {base}", up)
        down = functions["data/clases/functions/pranks/costo_degrado.mcfunction"]
        for base in (64, 128, 16):
            self.assertIn(f"scoreboard players set #c hcfg {base}", down)
        request = functions["data/clases/functions/pranks/solicitar.mcfunction"]
        self.assertIn("unless score #viernes hcfg matches 1", request)

    def test_tags_silent_gear_para_specialities(self):
        import json
        tags = {
            "minecraft": ("pickaxes", "axes", "shovels", "hoes"),
            "specialities": ("melee_weapons", "ranged_weapons"),
        }
        with zipfile.ZipFile(ROOT / "custom.zip") as zf:
            for ns, names in tags.items():
                for name in names:
                    data = json.loads(zf.read(f"data/{ns}/tags/items/{name}.json"))
                    self.assertIs(data["replace"], False)
                    self.assertTrue(data["values"])
                    for v in data["values"]:
                        self.assertTrue(v["id"].startswith(("silentgear:", "#forge:tools/")))
                        self.assertIs(v["required"], False)

    def test_casual_inicializa_marcadores(self):
        with zipfile.ZipFile(ROOT / "custom.zip") as zf:
            seg = zf.read("data/clases/functions/perks/casual/segundo.mcfunction").decode()
            ini = zf.read("data/clases/functions/init.mcfunction").decode()
        for text in (seg, ini):
            self.assertIn("unless score @s casual_used matches 0.. run scoreboard players set @s casual_used 0", text)

    def test_perks_se_reaplican_al_reaparecer(self):
        with zipfile.ZipFile(ROOT / "custom.zip") as zf:
            fn = zf.read("data/clases/functions/perks/al_reaparecer.mcfunction").decode()
            load = zf.read("data/clases/functions/load.mcfunction").decode()
            tick = zf.read("data/clases/functions/tick.mcfunction").decode()
        self.assertIn("scoreboard objectives add clases_muerte deathCount", load)
        self.assertIn("function clases:perks/al_reaparecer", tick)
        for obj in ("ap_casual_vida", "ap_casual_danio", "ap_casual_velocidad", "ap_casual_xp"):
            self.assertIn(f"scoreboard players set @s {obj} 0", fn)

    def test_claim_public_sin_comandos_de_opac(self):
        with zipfile.ZipFile(ROOT / "custom.zip") as zf:
            fn = zf.read("data/clases/functions/admin/spawn/claim_public.mcfunction").decode()
        for line in fn.splitlines():
            if line.strip() and not line.startswith("#"):
                self.assertTrue(line.startswith("tellraw "), line)

    def test_sync_equipo_clase_faccion(self):
        with zipfile.ZipFile(ROOT / "custom.zip") as zf:
            rec = zf.read("data/clases/functions/general/recalcular.mcfunction").decode()
            fn = zf.read("data/clases/functions/general/sync_equipo.mcfunction").decode()
        self.assertIn("execute as @a[team=] run function clases:general/sync_equipo", rec)
        for i in range(7):
            self.assertIn(f"@a[team=p{i}_none] run function clases:general/sync_equipo", rec)
        self.assertIn("function clases:admin/faccion/actualizar", fn)
        self.assertIn("return 0", fn)


    def test_proficiencies_cubren_mods(self):
        base = "data/specialities/tags/items/"
        def ids(n):
            d = json.loads(self.zip_file.read(base + n + ".json"))
            self.assertFalse(d["replace"], n)
            return {v["id"] if isinstance(v, dict) else v for v in d["values"]}
        sm = ids("smelted_metals")
        for i in ("#forge:ingots", "#forge:gems", "#forge:glass", "minecraft:glass", "minecraft:stone",
                  "minecraft:charcoal", "minecraft:cooked_beef", "minecraft:white_glazed_terracotta"):
            self.assertIn(i, sm)
        for piece in ("helmet", "chestplate", "leggings", "boots"):
            self.assertIn("silentgear:" + piece, ids("heavy_armor"))
        self.assertIn("silentgear:shield", ids("smithing_items"))
        self.assertIn("#forge:tools/bows", ids("ranged_weapons"))
        # sin ciclos: nunca referenciar forge:tools/* desde los tags vanilla de herramientas
        for t in ("pickaxes", "axes", "shovels", "hoes"):
            raw = self.zip_file.read(f"data/minecraft/tags/items/{t}.json").decode()
            self.assertNotIn("forge:tools", raw, t)


    def test_fine_silk_y_huevos_goblin(self):
        import json
        with zipfile.ZipFile(ROOT / "custom.zip") as zf:
            fn = zf.read("data/clases/functions/crafteo/fine_silk.mcfunction").decode()
            tick = zf.read("data/clases/functions/tick.mcfunction").decode()
            load = zf.read("data/clases/functions/load.mcfunction").decode()
            self.assertIn("scoreboard objectives add fine_silk trigger", load)
            self.assertIn("function clases:crafteo/fine_silk", tick)
            dar = zf.read("data/clases/functions/crafteo/fine_silk_dar.mcfunction").decode()
            zf.read("data/clases/functions/crafteo/fine_silk_faltan.mcfunction")
            self.assertIn("matches 320..", fn)
            self.assertIn("matches 256..", fn)
            self.assertIn("function clases:crafteo/fine_silk_dar", fn)
            self.assertIn("clear @s minecraft:string 320", dar)
            self.assertIn("clear @s minecraft:spider_eye 256", dar)
            self.assertLess(dar.index("give @s silentgear:fine_silk"), dar.index("clear @s minecraft:string 320"))
            for name in ("goblin_trader_spawn_egg", "vein_goblin_trader_spawn_egg"):
                r = json.loads(zf.read(f"data/clases/recipes/{name}.json"))
                self.assertEqual(r["conditions"][0]["type"], "forge:item_exists")
                self.assertEqual(r["type"], "minecraft:crafting_shaped")
                self.assertEqual(len(r["pattern"]), 3)
                used = set("".join(r["pattern"]))
                self.assertEqual(used, set(r["key"]))

    def test_loot_fortuna_glowstone_chorus_bananas(self):
        import json
        with zipfile.ZipFile(ROOT / "custom.zip") as zf:
            g = json.loads(zf.read("data/minecraft/loot_tables/blocks/glowstone.json"))
            txt = json.dumps(g)
            self.assertIn("minecraft:ore_drops", txt)
            self.assertNotIn("limit_count", txt)
            c = json.loads(zf.read("data/minecraft/loot_tables/blocks/chorus_plant.json"))
            self.assertIn("minecraft:fortune", json.dumps(c))
            l = json.loads(zf.read("data/silentgear/loot_tables/blocks/netherwood_leaves.json"))
            ch = [x["chances"] for p in l["pools"] for e in p["entries"] if e.get("name") == "silentgear:nether_banana"
                  for x in e["conditions"] if x.get("condition") == "minecraft:table_bonus"]
            self.assertEqual(len(ch), 1)
            self.assertTrue(all(b > 0.005 for b in ch[0]))
            self.assertGreaterEqual(len(ch[0]), 256)  # Super Enchants: sin tope efectivo en IV
            self.assertEqual(ch[0], sorted(ch[0]))

    def test_rods_solo_rod_se_pueden_gradear(self):
        import json
        with zipfile.ZipFile(ROOT / "custom.zip") as zf:
            for n in ("blaze_rod", "end_rod", "wood/rough"):
                d = json.loads(zf.read(f"data/silentgear/silentgear_materials/{n}.json"))
                ci = d["crafting_items"]
                self.assertEqual(ci["main"], ci["subs"]["rod"])

    def test_curios_slots_extra_y_smithing_amplio(self):
        import json
        with zipfile.ZipFile(ROOT / "custom.zip") as zf:
            for s in ("ring", "necklace", "back", "bracelet", "hands", "curio", "spellbook"):
                d = json.loads(zf.read(f"data/clases/curios/slots/{s}.json"))
                self.assertGreaterEqual(d["size"], 1)
            for s in ("head", "body", "belt", "charm"):
                self.assertNotIn(f"data/clases/curios/slots/{s}.json", zf.namelist())
            t = json.loads(zf.read("data/specialities/tags/items/smithing_items.json"))
            ids = {v["id"] for v in t["values"]}
            self.assertGreater(len(ids), 800)
            self.assertIn("minecraft:iron_pickaxe", ids)
            self.assertIn("minecraft:oak_planks", ids)
            self.assertIn("silentgear:shield", ids)
            self.assertTrue(all(v.get("required") is False for v in t["values"]))
            for malo in ("minecraft:iron_block", "minecraft:diamond_block", "minecraft:iron_ingot",
                         "minecraft:gold_nugget", "minecraft:hay_block"):
                self.assertNotIn(malo, ids)

    def test_starlight_charger_conserva_carga_con_toque_de_seda(self):
        import json
        with zipfile.ZipFile(ROOT / "custom.zip") as zf:
            t = json.loads(zf.read("data/silentgear/loot_tables/blocks/starlight_charger.json"))
            txt = json.dumps(t)
            self.assertIn("minecraft:silk_touch", txt)
            self.assertIn("BlockEntityTag.Charge", txt)
            self.assertIn('"source": "Charge"', txt.replace('"source":"Charge"', '"source": "Charge"'))


if __name__ == "__main__":
    unittest.main()
