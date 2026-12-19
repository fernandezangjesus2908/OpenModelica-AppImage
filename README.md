# OpenModelica AppImage — build comunitario portátil y actualizable para Linux (x86_64)

[![Release](https://img.shields.io/github/v/release/fernandezangjesus2908/OpenModelica-AppImage?label=release&logo=github)](https://github.com/fernandezangjesus2908/OpenModelica-AppImage/releases/latest)
[![License: GPL-3.0](https://img.shields.io/badge/license-GPL--3.0-blue.svg)](LICENSE)
[![Community build](https://img.shields.io/badge/status-community%20%C2%B7%20unofficial-orange.svg)](NOTICE.md)
[![Linux x86_64](https://img.shields.io/badge/platform-Linux%20x86__64-lightgrey.svg)](#compatibilidad-verificada)
[![glibc >= 2.34](https://img.shields.io/badge/glibc-%3E%3D%202.34-informational.svg)](#requisitos)
[![Docs](https://img.shields.io/badge/docs-fernandezangjesus2908.github.io-blue.svg)](https://fernandezangjesus2908.github.io/OpenModelica-AppImage/)

**AppImage no oficial, portable y con actualización incremental (zsync) de OpenModelica 1.27.2**, con OMEdit, `omc`, OMShell, OMNotebook, OMPlot, OMSimulator y las bibliotecas Modelica estándar en caché. Pensada para funcionar en **Ubuntu, Debian, Fedora, Arch Linux** y otras distribuciones modernas de Linux x86_64 sin instalar OpenModelica desde los repositorios del sistema.

**Web del proyecto:** <https://fernandezangjesus2908.github.io/OpenModelica-AppImage/>

> [!IMPORTANT]
> **Proyecto comunitario no oficial.** Este AppImage no está afiliado, patrocinado ni respaldado por el Open Source Modelica Consortium (OSMC) ni por Linköpings universitet. **OpenModelica** y su logotipo pertenecen a OSMC; **Modelica** es una marca registrada de la Modelica Association. Todo el mérito de OpenModelica es de OSMC, Linköpings universitet y sus contribuyentes.
>
> Si quieres apoyar el proyecto, lo mejor es hacerlo a través de sus canales oficiales: [donar a OSMC](https://openmodelica.org/home/openmodelica-donation/), [hacerte miembro o colaborador](https://openmodelica.org/home/consortium/), [contribuir en GitHub](https://github.com/OpenModelica/OpenModelica) o [citar OpenModelica](https://github.com/OpenModelica/OpenModelica/blob/master/CITATION.cff). Más información en la sección [Apoyar a OpenModelica](#apoyar-a-openmodelica-osmc) y en [`NOTICE.md`](NOTICE.md).

## English overview

**OpenModelica Community AppImage (unofficial, Linux x86_64)** — A portable, self-updating AppImage of OpenModelica 1.27.2 that runs on Ubuntu, Debian, Fedora, Arch Linux and other distributions with glibc ≥ 2.34. It bundles OMEdit, `omc`, OMShell, OMNotebook, OMPlot, OMSimulator, the cached Modelica Standard Library releases, and incremental zsync updates via GitHub Releases, GearLever, AppImageUpdate or `--update`.

**This is an unofficial community packaging, not affiliated with or endorsed by the Open Source Modelica Consortium (OSMC).** "OpenModelica" and its logo belong to OSMC; "Modelica" is a registered trademark of the Modelica Association. All credit for OpenModelica goes to OSMC, Linköping University and the OpenModelica contributors. Please support the upstream project at <https://openmodelica.org/> and see [`NOTICE.md`](NOTICE.md) for full attribution and licensing details. Official Linux packages (APT/RPM) are available at <https://openmodelica.org/download/download-linux/>.

Download the latest `.AppImage` from the [Releases page](https://github.com/fernandezangjesus2908/OpenModelica-AppImage/releases/latest), make it executable and run it:

```bash
chmod +x OpenModelica-1.27.2-x86_64.AppImage
./OpenModelica-1.27.2-x86_64.AppImage              # Launch OMEdit
./OpenModelica-1.27.2-x86_64.AppImage omc --version
./OpenModelica-1.27.2-x86_64.AppImage --update -r  # Update in place via zsync
```

## ¿Qué es OpenModelica?

[OpenModelica](https://openmodelica.org/) es un entorno libre y de código abierto para modelado y simulación basado en el lenguaje [Modelica](https://modelica.org/), desarrollado por el Open Source Modelica Consortium (OSMC) en Linköpings universitet junto a una comunidad internacional. Incluye el compilador `omc`, el entorno gráfico OMEdit, OMShell, OMNotebook, OMPlot, OMSimulator (FMI/SSP), OMPython y herramientas asociadas.

Este repositorio **no desarrolla OpenModelica**: solo lo empaqueta como AppImage para facilitar su uso y actualización en Linux. El código fuente oficial y todos los derechos sobre OpenModelica están en <https://github.com/OpenModelica/OpenModelica>.

## Contenido del AppImage

- `OMEdit` (interfaz gráfica; se inicia por defecto)
- `omc` (compilador/CLI de OpenModelica)
- `OMShell`, `OMShell-terminal`, `OMNotebook`, `OMPlot`
- `OMSimulator`, `OMSimulatorPython3`
- Bibliotecas Modelica incluidas en caché: `Modelica 4.1.0+maint.om`, `4.0.0+maint.om`, `3.2.3+maint.om`, `ModelicaServices`, `Complex`, `ObsoleteModelica4` y `ModelicaReference` (se extraen a `~/.openmodelica/libraries` automáticamente la primera vez, sin requerir Internet).
- Herramienta de actualización integrada (`appimageupdatetool`) e información de actualización ZSync incrustada.
- Avisos de licencia y atribución de OpenModelica, además de [`NOTICE.md`](NOTICE.md) y este README dentro de `/usr/share/doc/openmodelica-appimage/` del AppImage.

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
- `docs/`: página web estática del proyecto para GitHub Pages.
- `NOTICE.md`: atribución, marcas registradas y enlaces de apoyo al proyecto OpenModelica/OSMC.

## Notas y limitaciones

- La primera vez que se usa `loadModel(Modelica)` en un `HOME` limpio puede intentar consultar el índice de bibliotecas en línea; si no hay red, las bibliotecas en caché incluidas se extraen igualmente.
- Los ejecutables de simulación generados por `omc` enlazan las bibliotecas de runtime mediante la ruta del AppImage montado; si necesitas ejecutar un binario de simulación fuera del AppImage, compila/enlaza con una instalación de OpenModelica del sistema o mantén las bibliotecas runtime disponibles.
- El AppImage no está firmado con GPG, por lo que `appimageupdatetool` muestra un aviso de validación; la integridad de la descarga se verifica mediante el hash SHA-1 de zsync.
- `--update` sobrescribe el AppImage en el mismo archivo y guarda una copia de seguridad `<archivo>.zs-old`; añade `-r` (`--update -r`) para eliminarla tras una actualización correcta.
- Los plugins OSG opcionales que arrastran dependencias muy pesadas (gdal, ffmpeg, poppler, Coin, Collada, SVG) se excluyen para reducir el tamaño; OMEdit funciona con los plugins restantes.
- Los drivers gráficos (Mesa, NVIDIA, AMD, Vulkan, etc.) se usan siempre del sistema anfitrión.

## Apoyar a OpenModelica (OSMC)

Este AppImage solo facilita la distribución en Linux. Si te resulta útil, **apoya directamente a quienes hacen posible OpenModelica**:

- 💝 **Donar al OSMC** (organización sin ánimo de lucro): <https://openmodelica.org/home/openmodelica-donation/>
- 🤝 **Hacerse miembro del OSMC**: <https://openmodelica.org/home/consortium/>
- 🛠️ **Contribuir al proyecto oficial**: <https://github.com/OpenModelica/OpenModelica/blob/master/CONTRIBUTING.md>
- 🐛 **Reportar errores de OpenModelica upstream**: <https://github.com/OpenModelica/OpenModelica/issues>
- 💬 **Participar en las discusiones oficiales**: <https://github.com/OpenModelica/OpenModelica/discussions>
- 📚 **Documentación oficial**: <https://openmodelica.org/doc/OpenModelicaUsersGuide/latest/>
- 📝 **Citar OpenModelica en trabajos académicos**: <https://github.com/OpenModelica/OpenModelica/blob/master/CITATION.cff>
- 🌐 **Web oficial y descargas APT/RPM**: <https://openmodelica.org/> · <https://openmodelica.org/download/download-linux/>

Si necesitas soporte oficial o paquetes gestionados por el sistema, utiliza las descargas oficiales de OpenModelica. Para incidencias de este empaquetado AppImage, abre un issue en este repositorio.

## Créditos y reconocimiento

- **OpenModelica**: © 1998–Open Source Modelica Consortium (OSMC), c/o Linköpings universitet. Desarrollado por OSMC y sus contribuyentes. <https://openmodelica.org/> · <https://github.com/OpenModelica/OpenModelica>
- **Modelica y Modelica Standard Library**: [Modelica Association](https://modelica.org/). "Modelica" es marca registrada de la Modelica Association.
- **Componentes de terceros**: Qt 5 / Qt WebEngine, OpenSceneGraph, SUNDIALS, bibliotecas del sistema Ubuntu 22.04 y otras dependencias, con sus respectivas licencias y titulares.
- **Formato y herramientas AppImage**: [AppImage](https://github.com/AppImage) y [AppImageUpdate](https://github.com/AppImage/AppImageUpdate) (MIT).
- **Empaquetado comunitario**: scripts de este repositorio bajo GPL-3.0. Consulta [`NOTICE.md`](NOTICE.md) para la atribución completa, avisos de marcas y enlaces de apoyo.

## Licencia y marcas

OpenModelica 1.27.2 se distribuye bajo **OSMC Public License 1.2 o GPLv3** (según los avisos de copyright de los paquetes oficiales; las versiones actuales upstream pueden ofrecer OSMC-PL 1.8 o AGPLv3). Los avisos de copyright y licencias de los paquetes incluidos están dentro del AppImage en `/usr/share/doc/openmodelica-appimage/licenses/` y también en `AppDir/` tras compilar. Los scripts de empaquetado de este repositorio están bajo GPL-3.0 (`LICENSE`).

**Este empaquetado AppImage es no oficial y no está afiliado, patrocinado ni respaldado por OSMC ni por Linköpings universitet.** El nombre OpenModelica y su logotipo pertenecen a OSMC; "Modelica" es una marca registrada de la Modelica Association. Se usan únicamente para identificar el software original. Consulta los [términos de servicio de OpenModelica](https://openmodelica.org/terms-of-service/) y [`NOTICE.md`](NOTICE.md).
