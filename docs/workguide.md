# Guía de trabajo y publicación

## Archivos de esta carpeta

- `custom.zip`: único ZIP de entrega; no editarlo directamente.
- `custom/`: copia de trabajo local, ignorada por Git.
- `dev/`: herramientas, logs, capturas y notas locales; no se publica.
- `docs/`, `tests/`, `.github/workflows/`, `README.md` y `LICENSE`: contenido mantenido en el repositorio.

El `custom/` actual es ligeramente más reciente que el ZIP solo por la descripción de `pack.mcmeta`; el resto de los 2.681 archivos coincide con el contenido del ZIP. No promociones una copia de trabajo por fecha: usa la checklist y valida el candidato que vayas a entregar.

## Validación local

Con Python 3.11 o posterior, ejecuta desde la raíz:

```sh
python3 -m unittest discover -s tests -v
```

Estas pruebas validan el ZIP oficial: CRC, entradas, JSON, pack format y los regresos conocidos de RTP/Lootr. No ejecutan Minecraft ni Forge.

Para comprobar un candidato empaquetado fuera de la raíz, puedes validar temporalmente sustituyendo `custom.zip` solo en una copia de trabajo limpia del repositorio. No guardes ZIPs candidatos en la raíz y no reemplaces el ZIP oficial antes de las pruebas de juego y de actualizar la checklist/checksum.

## Pruebas en juego y promoción

1. Conserva una copia del mundo y usa Minecraft Java 1.20.1 con Forge y las mismas versiones de mods que Aternos.
2. Instala el candidato como ZIP en `saves/<mundo>/datapacks/`, ejecuta `/reload` y revisa `latest.log`.
3. Completa las pruebas pendientes en [`checklist.md`](checklist.md). Distingue claramente entre validación estática y comportamiento probado dentro del juego.
4. Comprueba CRC, rutas duplicadas, archivos JSON, llamadas a funciones y SHA-256 del candidato.
5. Actualiza el SHA-256 y el estado de pruebas en la checklist antes de promover el candidato como `custom.zip`.
6. Deja un solo ZIP de entrega en la raíz. Sube ese ZIP a `world/datapacks/` sin descomprimir y conserva la copia de seguridad del mundo.

El workflow de GitHub comprueba el `custom.zip` versionado. No incluye las herramientas ni los logs locales de `dev/`.
