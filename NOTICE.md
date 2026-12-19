# Avisos de atribución, marcas y licencias

> **English summary:** This is an **unofficial, community-maintained** AppImage packaging of OpenModelica. It is not affiliated with, sponsored by, or endorsed by the Open Source Modelica Consortium (OSMC) or Linköping University. OpenModelica and its logo belong to OSMC; "Modelica" is a registered trademark of the Modelica Association. All credit for OpenModelica belongs to OSMC, Linköping University, and the OpenModelica contributors. Please support the upstream project at <https://openmodelica.org/>.

## Proyecto no oficial

Este repositorio y las AppImage publicadas en él son un **empaquetado comunitario no oficial** de OpenModelica. No forman parte del proyecto OpenModelica, no están afiliados al Open Source Modelica Consortium (OSMC) ni a Linköpings universitet, y no cuentan con su patrocinio ni respaldo.

El nombre **OpenModelica**, su logotipo y los iconos procedentes de los paquetes oficiales pertenecen a sus titulares (OSMC y sus licenciantes). Se utilizan aquí únicamente de forma descriptiva para identificar el software original que se empaqueta y para que la aplicación se reconozca como lo que es: OpenModelica. El icono de la aplicación es el icono original de OMEdit incluido sin modificar en los paquetes oficiales de OpenModelica.

**Modelica** es una marca registrada de la [Modelica Association](https://modelica.org/). Este proyecto no está afiliado ni respaldado por la Modelica Association.

Términos de servicio y marcas del sitio oficial de OpenModelica: <https://openmodelica.org/terms-of-service/>

## Reconocimiento a OpenModelica y a su comunidad

OpenModelica es un entorno de modelado y simulación basado en Modelica, desarrollado desde 1998 por el **Open Source Modelica Consortium (OSMC)**, una organización sin ánimo de lucro con sede en Linköpings universitet (Suecia), junto con numerosos contribuyentes y colaboradores internacionales.

- **Sitio oficial:** <https://openmodelica.org/>
- **Descargas oficiales para Linux (APT/RPM):** <https://openmodelica.org/download/download-linux/>
- **Código fuente oficial:** <https://github.com/OpenModelica/OpenModelica>
- **Documentación oficial (User's Guide):** <https://openmodelica.org/doc/OpenModelicaUsersGuide/latest/>
- **Errores, sugerencias y debates upstream:** <https://github.com/OpenModelica/OpenModelica/issues> y <https://github.com/OpenModelica/OpenModelica/discussions>
- **Cómo contribuir upstream:** <https://github.com/OpenModelica/OpenModelica/blob/master/CONTRIBUTING.md>
- **Cómo citar OpenModelica:** <https://github.com/OpenModelica/OpenModelica/blob/master/CITATION.cff>
- **Open Source Modelica Consortium (OSMC):** <https://openmodelica.org/home/consortium/>
- **Donaciones a OSMC:** <https://openmodelica.org/home/openmodelica-donation/>

Este AppImage **no es una alternativa oficial** ni sustituye a los paquetes APT/RPM publicados por OSMC. Si necesitas soporte oficial, actualizaciones gestionadas por el sistema o acceso a los canales oficiales, utiliza las descargas de <https://openmodelica.org/download/download-linux/>.

Los errores del empaquetado AppImage (por ejemplo, problemas de integración con el escritorio o con el actualizador) deben comunicarse en el repositorio de este proyecto. Los errores del compilador, de OMEdit, de las bibliotecas Modelica o del propio OpenModelica deben reportarse **upstream** en el repositorio oficial de OpenModelica.

## Cómo apoyar al proyecto OpenModelica

La forma más útil de generar reconocimiento y apoyar a OpenModelica es hacerlo directamente a través de sus canales oficiales:

1. **Donar al OSMC** para financiar el desarrollo y mantenimiento: <https://openmodelica.org/home/openmodelica-donation/>
2. **Hacerse miembro del OSMC** (empresas, instituciones, universidades o individuos): <https://openmodelica.org/home/consortium/>
3. **Contribuir al código, la documentación, las traducciones o las pruebas** upstream: <https://github.com/OpenModelica/OpenModelica/blob/master/CONTRIBUTING.md>
4. **Citar OpenModelica** en publicaciones y trabajos académicos: <https://github.com/OpenModelica/OpenModelica/blob/master/CITATION.cff>
5. **Enlazar y difundir el proyecto oficial:** <https://openmodelica.org/> y <https://github.com/OpenModelica/OpenModelica>
6. **Apoyar a la Modelica Association** y a la Modelica Standard Library: <https://modelica.org/>

Si este AppImage te resulta útil, el mérito es de OpenModelica y de su comunidad. Considera donar o contribuir upstream: este empaquetado es solo un envoltorio de distribución cómodo para Linux.

## Licencias del software incluido

- **OpenModelica 1.27.2** y sus componentes (OMEdit, OMCompiler/`omc`, OMSimulator, OMShell, OMNotebook, OMPlot, bibliotecas y utilidades): Copyright © 1998–Open Source Modelica Consortium (OSMC). Los paquetes de la versión 1.27.2 incluidos en esta AppImage se distribuyen bajo **OSMC Public License (OSMC-PL) versión 1.2 o GNU GPL versión 3**, a elección del receptor, según los avisos de copyright de los propios paquetes. Las versiones actuales del código upstream pueden ofrecer OSMC-PL 1.8 o GNU AGPLv3. Los avisos de copyright y textos de licencia de los paquetes OpenModelica incluidos se encuentran dentro del AppImage en `/usr/share/doc/openmodelica-appimage/licenses/` (y en este repositorio, dentro de `AppDir/` tras compilar).
- **Modelica Standard Library** y demás bibliotecas incluidas en la caché de `omlibrary`: pertenecen a la Modelica Association y a sus respectivos autores; conservan sus propias licencias y avisos, disponibles en los paquetes originales y en <https://github.com/modelica/ModelicaStandardLibrary>.
- **Bibliotecas de terceros** empaquetadas para la ejecución (entre otras Qt 5/Qt WebEngine, OpenSceneGraph, SUNDIALS, bibliotecas del sistema Ubuntu 22.04): Copyright de sus respectivos autores y licencias (LGPL, GPL, BSD, MIT, entre otras). Los textos de licencia de los paquetes del sistema están disponibles en los paquetes originales de Ubuntu/Debian y los avisos de OpenModelica se incluyen en la AppImage.
- **Herramientas de actualización y formato AppImage:** El runtime y las herramientas de [AppImage](https://github.com/AppImage) y [AppImageUpdate](https://github.com/AppImage/AppImageUpdate) (MIT) pertenecen a sus autores y se usan bajo sus licencias respectivas.
- **Scripts de empaquetado de este repositorio:** se publican bajo **GNU General Public License v3.0**; consulta el archivo [`LICENSE`](LICENSE). Esta licencia no altera las licencias del software upstream empaquetado.

## Uso del nombre y del logotipo

Este proyecto utiliza el nombre OpenModelica exclusivamente para identificar el software upstream que distribuye, sin sugerir que OSMC o Linköpings universitet lo respaldan, patrocinan o mantienen. La página web del proyecto no utiliza el logotipo oficial como emblema propio; el icono incluido dentro de la AppImage proviene del paquete oficial de OMEdit y se conserva sin cambios.

Si OSMC desea que se ajuste algún uso del nombre o de la imagen en este empaquetado comunitario, puede plantearlo abriendo un issue en el repositorio del proyecto: <https://github.com/fernandezangjesus2908/OpenModelica-AppImage/issues>.

## Más información

- Página web del empaquetado comunitario: <https://fernandezangjesus2908.github.io/OpenModelica-AppImage/>
- Repositorio y releases: <https://github.com/fernandezangjesus2908/OpenModelica-AppImage>
- README en español: [`README.md`](README.md)
