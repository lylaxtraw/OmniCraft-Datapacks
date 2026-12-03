# OmniCraft Datapack

Datapack de clases para Minecraft Java 1.20.1 con Forge y Pufferfish's Skills.

## Entrega

- El código del datapack está en `src/` (`pack.mcmeta` y `data/`).
- `python3 tools/build.py` genera `custom.zip`; se instala en `world/datapacks/` sin extraer.
- Las versiones publicadas están en la sección Releases del repositorio.
- La documentación y la checklist están en [`docs/`](docs/).
- El workflow construye el ZIP y ejecuta las pruebas de [`tests/`](tests/) en `main` y en cada pull request.

Las pruebas automatizadas no sustituyen una prueba en Minecraft/Aternos. Consulta [`docs/checklist.md`](docs/checklist.md) antes de publicar una versión.
