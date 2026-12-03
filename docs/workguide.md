# Guía de trabajo y publicación

## Carpetas

- `src/`: fuente del datapack. Se edita aquí.
- `tools/`, `tests/`, `docs/`, `.github/workflows/`: se publican.
- `custom.zip`: se genera; no se edita ni se sube a Git.
- `dev/`: logs, capturas, mods y notas locales; no se publica.

## Construir y validar

Con Python 3.11 o posterior, desde la raíz:

```sh
python3 tools/build.py
python3 -m unittest discover -s tests -v
```

## Probar en juego

1. Haz una copia del mundo.
2. Copia `custom.zip` a `world/datapacks/` sin extraer.
3. Ejecuta `/reload`, revisa el log y completa [`checklist.md`](checklist.md).

## Publicar una versión

Con los cambios ya en `main` y probados:

```sh
git tag v1.0.0
git push origin v1.0.0
```

El workflow construye, prueba y publica `custom.zip` con su SHA-256 en Releases.
