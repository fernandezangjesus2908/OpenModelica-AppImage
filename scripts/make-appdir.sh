#!/usr/bin/env bash
# Assembles the OpenModelica AppDir inside the Ubuntu 22.04 builder container.
# Usage (host): docker run --rm -u $(id -u):$(id -g) -v "$PWD:/work" \
#   openmodelica-appimage-builder /work/scripts/make-appdir.sh
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APPDIR="${ROOT}/AppDir"

echo "[1/7] Creando estructura del AppDir..."
rm -rf "${APPDIR}"
mkdir -p "${APPDIR}/usr/bin" \
         "${APPDIR}/usr/lib" \
         "${APPDIR}/usr/lib/x86_64-linux-gnu" \
         "${APPDIR}/usr/share" \
         "${APPDIR}/usr/include"

# Binarios principales de OpenModelica
for bin in omc OMEdit OMNotebook OMPlot OMShell OMShell-terminal OMSimulator OMSimulatorPython3; do
  install -Dm755 "/usr/bin/${bin}" "${APPDIR}/usr/bin/${bin}"
done

copy_dir() {
  local src="$1" dst="$2"
  mkdir -p "${dst}"
  cp -a "${src}/." "${dst}/"
}

echo "[2/7] Copiando OpenModelica y sus datos..."
copy_dir /usr/lib/x86_64-linux-gnu/omc "${APPDIR}/usr/lib/x86_64-linux-gnu/omc"
copy_dir /usr/lib/omc "${APPDIR}/usr/lib/omc"
copy_dir /usr/include/omc "${APPDIR}/usr/include/omc"
copy_dir /usr/share/omc "${APPDIR}/usr/share/omc"
copy_dir /usr/share/omlibrary "${APPDIR}/usr/share/omlibrary"
copy_dir /usr/share/omedit "${APPDIR}/usr/share/omedit"
copy_dir /usr/share/OMSimulator "${APPDIR}/usr/share/OMSimulator"
copy_dir /usr/share/omnotebook "${APPDIR}/usr/share/omnotebook"
copy_dir /usr/share/omshell "${APPDIR}/usr/share/omshell"
if [ -d /usr/share/mime/packages ]; then
  mkdir -p "${APPDIR}/usr/share/mime/packages"
  cp -a /usr/share/mime/packages/omnotebook.xml "${APPDIR}/usr/share/mime/packages/" 2>/dev/null || true
fi

echo "[3/7] Copiando Qt5, WebEngine y OSG..."
copy_dir /usr/lib/x86_64-linux-gnu/qt5 "${APPDIR}/usr/lib/x86_64-linux-gnu/qt5"
copy_dir /usr/share/qt5 "${APPDIR}/usr/share/qt5"
if [ -d /usr/lib/x86_64-linux-gnu/osgPlugins-3.6.5 ]; then
  copy_dir /usr/lib/x86_64-linux-gnu/osgPlugins-3.6.5 "${APPDIR}/usr/lib/x86_64-linux-gnu/osgPlugins-3.6.5"
  # Plugins opcionales que arrastran dependencias enormes (gdal, ffmpeg, poppler, Coin, librsvg...)
  for heavy_plugin in osgdb_ffmpeg.so osgdb_gdal.so osgdb_ogr.so osgdb_pdf.so osgdb_iv.so osgdb_svg.so osgdb_dae.so; do
    rm -f "${APPDIR}/usr/lib/x86_64-linux-gnu/osgPlugins-3.6.5/${heavy_plugin}"
  done
fi

echo "[4/7] Copiando lanzadores, iconos, escritorio y documentación legal..."
install -Dm755 "${ROOT}/packaging/AppRun" "${APPDIR}/AppRun"
install -Dm644 "${ROOT}/packaging/qt.conf" "${APPDIR}/usr/bin/qt.conf"
install -Dm755 "${ROOT}/packaging/wrappers/clang" "${APPDIR}/usr/bin/clang"
install -Dm755 "${ROOT}/packaging/wrappers/clang" "${APPDIR}/usr/bin/clang++"
install -Dm755 "${ROOT}/packaging/wrappers/OMSimulatorPython3" "${APPDIR}/usr/bin/OMSimulatorPython3"
install -Dm644 "${ROOT}/packaging/OpenModelica.desktop" "${APPDIR}/OpenModelica.desktop"
mkdir -p "${APPDIR}/usr/share/applications" "${APPDIR}/usr/share/icons/hicolor/256x256/apps"
install -Dm644 "${ROOT}/packaging/OpenModelica.desktop" "${APPDIR}/usr/share/applications/OpenModelica.desktop"
install -Dm644 /usr/share/pixmaps/omedit.png "${APPDIR}/OpenModelica.png"
install -Dm644 /usr/share/pixmaps/omedit.png "${APPDIR}/usr/share/icons/hicolor/256x256/apps/OpenModelica.png"
ln -sfn OpenModelica.png "${APPDIR}/.DirIcon"

mkdir -p "${APPDIR}/usr/share/doc/openmodelica-appimage/licenses"
install -Dm644 "${ROOT}/README.md" "${APPDIR}/usr/share/doc/openmodelica-appimage/README.md"
install -Dm644 "${ROOT}/NOTICE.md" "${APPDIR}/usr/share/doc/openmodelica-appimage/NOTICE.md"
install -Dm644 "${ROOT}/LICENSE" "${APPDIR}/usr/share/doc/openmodelica-appimage/LICENSE"
for pkg in openmodelica omc omc-common omedit omlibrary omsimulator libomsimulator omplot omshell omnotebook; do
  if [ -f "/usr/share/doc/${pkg}/copyright" ]; then
    cp -a "/usr/share/doc/${pkg}/copyright" "${APPDIR}/usr/share/doc/openmodelica-appimage/licenses/copyright-${pkg}"
  fi
done
if [ -d /usr/share/common-licenses ]; then
  mkdir -p "${APPDIR}/usr/share/doc/openmodelica-appimage/licenses/common-licenses"
  cp -a /usr/share/common-licenses/. "${APPDIR}/usr/share/doc/openmodelica-appimage/licenses/common-licenses/"
fi

# Updater minimalista (appimageupdatetool + libs necesarias)
mkdir -p "${APPDIR}/usr/lib/openmodelica-appimage/updater"
cp -a "${ROOT}/packaging/updater/bin" "${APPDIR}/usr/lib/openmodelica-appimage/updater/"
cp -a "${ROOT}/packaging/updater/lib" "${APPDIR}/usr/lib/openmodelica-appimage/updater/"
chmod 755 "${APPDIR}/usr/lib/openmodelica-appimage/updater/bin/appimageupdatetool"
chmod 755 "${APPDIR}/usr/lib/openmodelica-appimage/updater/lib/"*
if [ -f /usr/lib/x86_64-linux-gnu/libgpg-error.so.0 ]; then
  cp -L /usr/lib/x86_64-linux-gnu/libgpg-error.so.0 "${APPDIR}/usr/lib/openmodelica-appimage/updater/lib/libgpg-error.so.0" 2>/dev/null || true
fi
# Usar la libz de Ubuntu 22.04 (compatible con glibc 2.35+) en lugar de la del host de compilación.
if [ -f /usr/lib/x86_64-linux-gnu/libz.so.1 ]; then
  cp -L /usr/lib/x86_64-linux-gnu/libz.so.1 "${APPDIR}/usr/lib/openmodelica-appimage/updater/lib/libz.so.1"
  chmod 755 "${APPDIR}/usr/lib/openmodelica-appimage/updater/lib/libz.so.1"
fi

VERSION="$(dpkg-query -W -f='${Version}' openmodelica 2>/dev/null || true)"
VERSION="${VERSION%%-*}"
[ -n "${VERSION}" ] || VERSION="1.27.2"
mkdir -p "${APPDIR}/usr/share/openmodelica-appimage"
printf '%s\n' "${VERSION}" > "${APPDIR}/usr/share/openmodelica-appimage/version"
sed -i "s/^X-AppImage-Version=.*/X-AppImage-Version=${VERSION}/" \
  "${APPDIR}/OpenModelica.desktop" "${APPDIR}/usr/share/applications/OpenModelica.desktop"

echo "[5/7] Resolviendo dependencias compartidas (ldd)..."
MULTIARCH="${APPDIR}/usr/lib/x86_64-linux-gnu"
mkdir -p "${MULTIARCH}" "${APPDIR}/usr/lib"

# Bibliotecas que deben venir del sistema anfitrión (glibc, C++ runtime, GPU).
EXCLUDE_RE='^(ld-linux-x86-64\.so\.2|libc\.so\.6|libm\.so\.6|libdl\.so\.2|libpthread\.so\.0|librt\.so\.1|libresolv\.so\.2|libutil\.so\.1|libanl\.so\.1|libnss_(files|dns|compat|hesiod|myhostname|resolve|systemd|mymachines)\.so\.2|libstdc\+\+\.so\.6|libgcc_s\.so\.1|libGL\.so\.[0-9]+|libEGL\.so\.[0-9]+|libGLX\.so\.[0-9]+|libOpenGL\.so\.[0-9]+|libGLESv2\.so\.[0-9]+|libGLESv1_CM\.so\.[0-9]+|libGLdispatch\.so\.[0-9]+|libglapi\.so\.[0-9]+|libdrm(_intel|_amdgpu|_nouveau|_radeon)?\.so\.[0-9]+|libgbm\.so\.[0-9]+|libvulkan\.so\.[0-9]+|libcuda\.so.*|libnvidia-.*|libEGL_mesa\.so.*|libGLX_mesa\.so.*|libGLESv2_mesa\.so.*)$'

UPDATER_DIR="${APPDIR}/usr/lib/openmodelica-appimage/updater"
declare -A PRESENT
while IFS= read -r -d '' f; do
  PRESENT["$(basename -- "${f}")"]=1
done < <(find "${APPDIR}/usr" -path "${UPDATER_DIR}" -prune -o \( -type f -o -type l \) -print0)

copied_any=1
round=0
while [ "${copied_any}" -eq 1 ]; do
  copied_any=0
  round=$((round + 1))
  while IFS= read -r -d '' f; do
    # ¿Es un ELF? (evita ldd sobre scripts, .mo, .a, etc.)
    magic="$(od -An -tx1 -N4 "${f}" 2>/dev/null | tr -d ' \n')"
    [ "${magic}" = "7f454c46" ] || continue
    while IFS= read -r line; do
      case "${line}" in
        *"=> not found"*)
          missing_base="$(printf '%s\n' "${line}" | awk '{print $1}')"
          if [ -z "${PRESENT[${missing_base}]:-}" ]; then
            echo "  ADVERTENCIA: dependencia no resuelta en $(basename "${f}"): ${line}" >&2
          fi
          continue
          ;;
        *"=> /"*)
          libpath="${line#*=> }"
          libpath="${libpath%% *}"
          ;;
        /*)
          libpath="${line%% *}"
          ;;
        *)
          continue
          ;;
      esac
      libbase="$(basename -- "${libpath}")"
      if [[ "${libbase}" =~ ${EXCLUDE_RE} ]]; then
        continue
      fi
      if [ -n "${PRESENT[${libbase}]:-}" ]; then
        continue
      fi
      if [ ! -e "${libpath}" ]; then
        echo "  ADVERTENCIA: no existe ${libpath} (requerido por $(basename "${f}"))" >&2
        continue
      fi
      cp -L "${libpath}" "${MULTIARCH}/${libbase}"
      chmod 755 "${MULTIARCH}/${libbase}"
      PRESENT["${libbase}"]=1
      copied_any=1
    done < <(ldd "${f}" 2>/dev/null || true)
  done < <(find "${APPDIR}/usr" -path "${UPDATER_DIR}" -prune -o \( -type f -o -type l \) -print0)
  [ "${round}" -lt 8 ] || { echo "Demasiadas rondas resolviendo dependencias" >&2; exit 1; }
done

# Enlaces de desarrollo necesarios para enlazar las simulaciones de omc (-llapack -lblas).
if [ -f "${MULTIARCH}/liblapack.so.3" ]; then
  ln -sfn ../lib/x86_64-linux-gnu/liblapack.so.3 "${APPDIR}/usr/lib/liblapack.so"
fi
if [ -f "${MULTIARCH}/libblas.so.3" ]; then
  ln -sfn ../lib/x86_64-linux-gnu/libblas.so.3 "${APPDIR}/usr/lib/libblas.so"
fi

# Enlazar todas las bibliotecas empaquetadas también en usr/lib: así los ejecutables
# de simulación generados por omc (que usan RPATH $OPENMODELICAHOME/usr/lib) las encuentran.
while IFS= read -r -d '' f; do
  base="$(basename -- "${f}")"
  ln -sfn "x86_64-linux-gnu/${base}" "${APPDIR}/usr/lib/${base}"
done < <(find "${MULTIARCH}" -maxdepth 1 -type f -name 'lib*.so*' -print0)

# Incrustar RPATHs relativos ($ORIGIN) en todos los ELF para no depender de LD_LIBRARY_PATH
# global (que contaminaría procesos del sistema como /bin/sh o el compilador anfitrión).
echo "[5b/7] Configurando RPATH relativos con patchelf..."
python3 - "${APPDIR}" <<'PY'
import os
import subprocess
import sys

appdir = sys.argv[1]
usr = os.path.join(appdir, "usr")
multiarch = os.path.join(usr, "lib", "x86_64-linux-gnu")
omcdir = os.path.join(multiarch, "omc")
usrlib = os.path.join(usr, "lib")
updater = os.path.join(usr, "lib", "openmodelica-appimage", "updater")
targets = [multiarch, omcdir, usrlib]

count = 0
for root, dirs, files in os.walk(usr):
    if root == updater or root.startswith(updater + os.sep):
        dirs[:] = []
        continue
    for name in files:
        path = os.path.join(root, name)
        if os.path.islink(path) or not os.path.isfile(path):
            continue
        try:
            with open(path, "rb") as fh:
                if fh.read(4) != b"\x7fELF":
                    continue
        except OSError:
            continue
        old = subprocess.run(["patchelf", "--print-rpath", path],
                             capture_output=True, text=True).stdout.strip()
        entries = [e for e in old.split(":") if e]
        directory = os.path.dirname(path)
        for target in targets:
            rel = os.path.relpath(target, directory)
            entry = "$ORIGIN" if rel == "." else "$ORIGIN/" + rel
            if entry not in entries:
                entries.append(entry)
        new_rpath = ":".join(entries)
        if new_rpath != old:
            res = subprocess.run(["patchelf", "--set-rpath", new_rpath, path],
                                 capture_output=True, text=True)
            if res.returncode != 0:
                print(f"patchelf falló en {path}: {res.stderr}", file=sys.stderr)
                sys.exit(1)
            count += 1

print(f"  ELF con RPATH actualizado: {count}")
PY

echo "[6/7] Comprobando dependencias críticas..."
for required in \
  "${APPDIR}/usr/bin/omc" \
  "${APPDIR}/usr/bin/OMEdit" \
  "${APPDIR}/usr/bin/clang" \
  "${APPDIR}/usr/bin/qt.conf" \
  "${APPDIR}/usr/lib/openmodelica-appimage/updater/bin/appimageupdatetool" \
  "${MULTIARCH}/libQt5Core.so.5" \
  "${MULTIARCH}/liblapack.so.3" \
  "${MULTIARCH}/libblas.so.3"; do
  [ -e "${required}" ] || { echo "Falta archivo esperado: ${required}" >&2; exit 1; }
done
# libSimulationRuntimeC.so etc. viven en el subdirectorio omc; comprobar allí explícitamente.
for required in \
  "${MULTIARCH}/omc/libSimulationRuntimeC.so" \
  "${MULTIARCH}/omc/libOpenModelicaCompiler.so"; do
  [ -e "${required}" ] || { echo "Falta archivo esperado: ${required}" >&2; exit 1; }
done

echo "[7/7] AppDir listo en ${APPDIR}"
du -sh "${APPDIR}" || true
