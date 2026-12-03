# OmniCraft — datapack de clases

Datapack de progresión, clases y subclases para **Minecraft Java 1.20.1**, desarrollado para el servidor Forge de OmniCraft. Añade árboles de habilidades de Pufferfish's Skills, progreso y perks, y funciones de administración para staff.

> **Compatibilidad:** está preparado para Minecraft 1.20.1 con Forge. Las versiones de mods que se indican abajo corresponden al entorno registrado para el proyecto; comprueba que coincidan con el servidor antes de instalar o actualizar. No se garantiza compatibilidad con otras versiones de Minecraft, loaders o versiones de los mods.

## Requisitos

### Servidor y cliente

| Componente | Versión de referencia | Dónde | Uso |
|---|---:|---|---|
| Minecraft Java | 1.20.1 | Servidor y clientes | Versión objetivo del datapack. |
| Minecraft Forge | 47.4.28 | Servidor y clientes | Loader observado en los logs de Aternos y CurseForge. |
| Java | 17 o posterior | Servidor y clientes | Runtime necesario para Minecraft 1.20.1. |
| Pufferfish's Skills | 0.19.2 | Servidor y clientes | Árboles de clase y subclase; las definiciones de `clases` están incluidas en este datapack. |
| Pufferfish's Attributes | 0.8.4 | Servidor y clientes | Atributos usados por perks y bonificaciones. |
| Specialities | 1.7.1 | Servidor y clientes | Sincronización de experiencia de habilidades con el progreso del datapack. |
| Lootr | 0.7.35.94 | Servidor y clientes | Cofres personales del spawn y de subclase. |
| Iron's Spells 'n Spellbooks | 3.16.4 | Servidor y clientes | Atributos y perks de maná; también tiene tablas de botín integradas. |

### Mods para funciones específicas

Estos mods no son necesarios para todas las funciones del datapack. Instálalos si quieres usar las integraciones correspondientes:

| Mod | Versión de referencia | Lado | Función |
|---|---:|---|---|
| Open Parties and Claims (OPAC) | 0.33.0 | Servidor | El generador de spawn crea el claim público del servidor. Configura `maxSingleClaimActionSize` en `16000` o más y el acceso del claim en `Every (E)` antes de generarlo. |
| Loot Integrations | 1.20.1-4.9 | Servidor | Añade la reliquia de bonificación a las tablas integradas. Las tablas de mods opcionales solo se aplican si esos mods están instalados. |
| FancyMenu | 3.11.0 | Servidor y todos los clientes | Abre las GUI personalizadas desde los triggers y funciones del datapack. |
| Konkrete | 1.8.0 | Servidor y todos los clientes con FancyMenu | Dependencia de FancyMenu. |
| Melody | 1.0.3 | Todos los clientes con FancyMenu | Biblioteca/dependencia de FancyMenu. |
| Elite Holograms | 1.20.1-1.3.0 | Solo servidor | Hologramas Top 10. |

Los layouts y las definiciones de pantallas de FancyMenu **no están incluidos** en este repositorio ni en `custom.zip`. Para usar esas GUI también hay que distribuir e instalar la configuración cliente compatible; tener solo el mod no basta. Sin ella, usa los comandos y menús de chat de respaldo disponibles en el datapack.

### Datapacks

- **Solo se instala este datapack:** `custom.zip`.
- No se requieren datapacks externos: las categorías de Pufferfish's Skills están dentro de `src/data/clases/puffish_skills/` y se empaquetan en `custom.zip`.
- No instales una carpeta `custom/` además del ZIP ni descomprimas el archivo dentro del mundo.

## Instalación rápida

1. Prepara un servidor Minecraft Java 1.20.1 con Forge y los mods necesarios para las funciones que vayas a utilizar. Los jugadores deben usar las versiones compatibles requeridas por esos mods.
2. Desde la raíz del repositorio, construye el datapack:

   ```sh
   python3 tools/build.py
   ```

3. Copia `custom.zip` a `world/datapacks/` sin extraerlo.
4. Inicia o reinicia el servidor. Si el servidor ya está en marcha, ejecuta `/reload` con permisos de operador y revisa el log.
5. Si activas las GUI de FancyMenu, instala también sus layouts y definiciones en cada cliente antes de probarlas.

Haz una copia de seguridad del mundo antes de probar o actualizar. Para generar el spawn, consulta la configuración de OPAC descrita arriba y las instrucciones de [`docs/workguide.md`](docs/workguide.md).

## Contenido

- Seis árboles de clase: Constructor, Luchador, Roleador, Técnico, Casual y Terreneitor.
- Hasta 39 subclases, perks, progresión de XP y sincronización con Specialities.
- Onboarding, conversión, tiempo conectado, AFK en TAB y herramientas de staff.
- Cofres personales Lootr, integración opcional de botín, generador de spawn y RTP.
- Integración opcional con Elite Holograms para los siete Top 10.
- GUI personalizadas de FancyMenu, sujetas a la instalación externa de sus layouts.

Algunas funciones requieren configuración de servidor, instalación de mods adicionales o comprobación dentro del juego. La validación automatizada del ZIP no equivale a una prueba en Minecraft/Aternos.

## Desarrollo y validación

- `src/`: fuente del datapack.
- `tools/build.py`: construye el `custom.zip` determinista a partir de `src/`.
- `tests/`: pruebas públicas de estructura y contenido del ZIP.
- `.github/workflows/validate-datapack.yml`: construye y valida en pushes a `main`, pull requests y ejecución manual.
- `.github/workflows/release.yml`: construye, prueba y adjunta el ZIP y su SHA-256 al crear un tag `v*`.
- [`docs/workguide.md`](docs/workguide.md): guía para construir, probar y publicar.

Para validar localmente:

```sh
python3 tools/build.py
python3 -m unittest discover -s tests -v
```

Consulta las [releases](https://github.com/lylaxtraw/OmniCraft-Datapacks/releases) para descargar versiones publicadas.

## Licencia

El software original de este repositorio se ofrece bajo la [PolyForm Noncommercial License 1.0.0](LICENSE). Esta licencia permite usos no comerciales según sus términos; no concede permiso para usos comerciales. Los mods, dependencias y marcas de terceros mantienen sus propias licencias.
