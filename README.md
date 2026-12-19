# OpenModelica AppImage (x86_64)

AppImage portable y **actualizable** de [OpenModelica](https://openmodelica.org/) estable **1.27.2**, pensado para funcionar en Ubuntu, Debian, Fedora, Arch Linux y otras distribuciones modernas de Linux x86_64.

Incluye OpenModelica, OMEdit, Qt5/WebEngine, OpenSceneGraph y las bibliotecas Modelica estándar prealmacenadas en caché, empaquetados sobre Ubuntu 22.04 (glibc 2.35) para maximizar la compatibilidad.

## Contenido

- `OMEdit` (interfaz gráfica; se inicia por defecto)
- `omc` (compilador/CLI de OpenModelica)
- `OMShell`, `OMShell-terminal`, `OMNotebook`, `OMPlot`
- `OMSimulator`, `OMSimulatorPython3`
- Bibliotecas Modelica incluidas en caché: `Modelica 4.1.0+maint.om`, `4.0.0+maint.om`, `3.2.3+maint.om`, `ModelicaServices`, `Complex`, `ObsoleteModelica4` y `ModelicaReference` (se extraen a `~/.openmodelica/libraries` automáticamente la primera vez, sin requerir Internet).
- Herramienta de actualización integrada (`appimageupdatetool`) e información de actualización ZSync incrustada.

## Requisitos

| Necesidad | Detalle |
|---|---|
| Arquitectura | `x86_64` |
| glibc | `>= 2.34` (Ubuntu 22.04+, Debian 12+, Fedora 35+, Arch Linux actual) |
| FUSE 2 (opcional) | Para montar el AppImage directamente: `libfuse2` / `libfuse2t64` (Ubuntu/Debian), `fuse-libs` (Fedora), `fuse2` (Arch). Sin FUSE puedes ejecutar con `APPIMAGE_EXTRACT_AND_RUN=1` (la extracción en cada arranque es más lenta). |
| GUI (OMEdit) | Sesión X11 o XWayland (`DISPLAY`) y bibliotecas gráficas del sistema (`libgl1`, `libegl1` en Ubuntu/Debian; `libglvnd-glx`, `libglvnd-egl` en Fedora; `libglvnd` en Arch). No se empaquetan drivers GPU. |
| Simulaciones | Compilador de C y `make` del sistema: `gcc g++ make libc6-dev` (Ubuntu/Debian), `gcc gcc-c++ make glibc-devel` (Fedora), `base-devel` (Arch). El AppImage redirige automáticamente las llamadas de `omc` a `clang` hacia el `clang` o `gcc` del anfitrión. |
| `OMSimulatorPython3` | Requiere `python3` del sistema. |

### Compatibilidad verificada

El AppImage final se probó en contenedores limpios con `APPIMAGE_EXTRACT_AND_RUN=1` y también montado con FUSE en Arch Linux:

| Distribución | glibc | Compilador usado | `omc` + simulación Modelica | OMEdit (offscreen) | `OMSimulatorPython3` |
|---|---|---|---|---|---|
| Ubuntu 22.04 LTS | 2.35 | GCC 11.4 | OK | OK | OK |
| Ubuntu 24.04 LTS | 2.39 | GCC 13.3 | OK | OK | OK |
| Debian 12 (bookworm) | 2.36 | GCC 12.2 | OK | OK | OK |
| Fedora 45 | 2.44 | GCC 16.2 | OK | OK | OK |
| Arch Linux (2026-12-13) | 2.44 | GCC 16.2 | OK | OK | OK |
| Arch Linux anfitrión (FUSE) | 2.44 | GCC 16.2 | OK | — | OK |

## Descarga y uso

Descarga `OpenModelica-1.27.2-x86_64.AppImage` desde la pestaña **Releases** de este repositorio y hazlo ejecutable:

```bash
chmod +x OpenModelica-1.27.2-x86_64.AppImage
./OpenModelica-1.27.2-x86_64.AppImage                 # Inicia OMEdit
./OpenModelica-1.27.2-x86_64.AppImage omc run.mos     # Ejecuta omc con un script
./OpenModelica-1.27.2-x86_64.AppImage OMShell          # OMShell
./OpenModelica-1.27.2-x86_64.AppImage --omc --version  # OpenModelica 1.27.2
./OpenModelica-1.27.2-x86_64.AppImage --help           # Ayuda completa
```

También puedes usar enlaces simbólicos con el nombre de la herramienta (por ejemplo `ln -s OpenModelica-1.27.2-x86_64.AppImage omc`) o instalar el AppImage con [GearLever](https://github.com/mijorus/gearlever) / AppImageLauncher para integrarlo en el menú de aplicaciones y actualizarlo automáticamente.

### Ejemplo de simulación

```modelica
// M.mo
model M
  Real x(start=1);
equation
  der(x) = -x;
end M;
```

```bash
OpenModelica-1.27.2-x86_64.AppImage omc run.mos
```

donde `run.mos` contiene:

```modelica
loadFile("M.mo");
loadModel(Modelica);
simulate(M, stopTime=1.0);
val(x, 1.0);
```

## Actualizaciones

El AppImage lleva incrustada esta información de actualización:

```text
gh-releases-zsync|fernandezangjesus2908|OpenModelica-AppImage|latest|OpenModelica-*-x86_64.AppImage.zsync
```

Cada nueva versión se publica como release de GitHub junto con su archivo `.zsync`. Las actualizaciones son incrementales (zsync descarga solo los bloques que cambian).

### Desde GearLever

GearLever detecta automáticamente la información de actualización incrustada y ofrece actualizar el AppImage cuando se publique una nueva release.

### Desde el propio AppImage

```bash
./OpenModelica-1.27.2-x86_64.AppImage --check-update   # Código 1 si hay actualización, 0 si está al día
./OpenModelica-1.27.2-x86_64.AppImage --update         # Actualiza en el mismo archivo (guarda copia .zs-old)
./OpenModelica-1.27.2-x86_64.AppImage --update -r      # Actualiza y elimina la copia antigua .zs-old
./OpenModelica-1.27.2-x86_64.AppImage --describe-update
./OpenModelica-1.27.2-x86_64.AppImage --update --help  # Opciones de appimageupdatetool
```

### Con AppImageUpdate

También funciona con [AppImageUpdate](https://github.com/AppImage/AppImageUpdate) y la mayoría de gestores compatibles con actualización AppImage (GearLever, AppImageUpdate GUI, etc.).

## Compilación

Los scripts construyen el AppDir dentro de un contenedor `ubuntu:22.04` usando los paquetes oficiales de OpenModelica para `jammy` (`build.openmodelica.org`), resuelven la clausura de bibliotecas compartidas excluyendo glibc, `libstdc++`, `libgcc_s` y bibliotecas de GPU/drivers, e incrustan RPATH relativos `$ORIGIN` en todos los ELF para no necesitar `LD_LIBRARY_PATH` global.

Requisitos: Docker (usuario en el grupo `docker`), `curl` y `bash`.

```bash
# 1) Imagen constructora (Ubuntu 22.04 + OpenModelica jammy + dependencias)
docker build -t openmodelica-appimage-builder build

# 2) Construir AppDir y empaquetar AppImage + .zsync en out/
./scripts/build-appimage.sh
```

`build-appimage.sh` descarga automáticamente `appimagetool` si no se indica `APPIMAGETOOL_APPDIR` (directorio extraído de appimagetool).

Estructura del proyecto:

- `build/Dockerfile`: imagen constructora.
- `packaging/AppRun`: lanzador multiherramienta y gestión de actualizaciones.
- `packaging/wrappers/clang`: redirección de `clang`/`clang++` al compilador del sistema.
- `packaging/wrappers/OMSimulatorPython3`: lanzador corregido de `OMSimulatorPython3` (comillas en argumentos y `PYTHONPATH` correcto).
- `packaging/updater/`: `appimageupdatetool` mínimo con sus bibliotecas.
- `scripts/make-appdir.sh`: ensamblado del AppDir, clausura `ldd`, RPATHs y enlaces.
- `scripts/build-appimage.sh`: empaquetado final y generación de `.zsync`.

## Notas y limitaciones

- La primera vez que se usa `loadModel(Modelica)` en un `HOME` limpio puede intentar consultar el índice de bibliotecas en línea; si no hay red, las bibliotecas en caché incluidas se extraen igualmente.
- Los ejecutables de simulación generados por `omc` enlazan las bibliotecas de runtime mediante la ruta del AppImage montado; si necesitas ejecutar un binario de simulación fuera del AppImage, compila/enlaza con una instalación de OpenModelica del sistema o mantén las bibliotecas runtime disponibles.
- El AppImage no está firmado con GPG, por lo que `appimageupdatetool` muestra un aviso de validación; la integridad de la descarga se verifica mediante el hash SHA-1 de zsync.
- `--update` sobrescribe el AppImage en el mismo archivo y guarda una copia de seguridad `<archivo>.zs-old`; añade `-r` (`--update -r`) para eliminarla tras una actualización correcta.
- Los plugins OSG opcionales que arrastran dependencias muy pesadas (gdal, ffmpeg, poppler, Coin, Collada, SVG) se excluyen para reducir el tamaño; OMEdit funciona con los plugins restantes.
- Los drivers gráficos (Mesa, NVIDIA, AMD, Vulkan, etc.) se usan siempre del sistema anfitrión.

## Licencia y créditos

OpenModelica es desarrollado por el Open Source Modelica Consortium (OSMC) y se distribuye bajo OSMC Public License 1.2 o GPLv3. Los avisos de copyright y licencias de los paquetes incluidos están en `AppDir/usr/share/doc/openmodelica-appimage/licenses/` y también dentro del AppImage. Este empaquetado AppImage es no oficial y no está afiliado a OSMC.
