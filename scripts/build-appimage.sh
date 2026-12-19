#!/usr/bin/env bash
# Construye el AppImage de OpenModelica de forma reproducible.
# Requisitos en el anfitrión: docker (con el grupo del usuario) y curl.
# Opcional: APPIMAGETOOL_APPDIR apuntando a un appimagetool extraído.
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT}"

BUILDER_IMAGE="${BUILDER_IMAGE:-openmodelica-appimage-builder}"
UPDATER_INFO="gh-releases-zsync|fernandezangjesus2908|OpenModelica-AppImage|latest|OpenModelica-*-x86_64.AppImage.zsync"

if ! docker image inspect "${BUILDER_IMAGE}" >/dev/null 2>&1; then
  echo "==> Construyendo imagen constructora ${BUILDER_IMAGE}..."
  docker build -t "${BUILDER_IMAGE}" "${ROOT}/build"
fi

echo "==> Generando AppDir dentro del contenedor..."
mkdir -p "${ROOT}/build"
docker run --rm -u "$(id -u):$(id -g)" -v "${ROOT}:/work" \
  "${BUILDER_IMAGE}" bash /work/scripts/make-appdir.sh \
  > "${ROOT}/build/make-appdir.log" 2>&1 || {
    tail -40 "${ROOT}/build/make-appdir.log" >&2
    exit 1
  }
tail -4 "${ROOT}/build/make-appdir.log"

APPT_DIR="${APPIMAGETOOL_APPDIR:-}"
if [ -z "${APPT_DIR}" ] || [ ! -x "${APPT_DIR}/AppRun" ]; then
  APPT_DIR="${ROOT}/build/tools/squashfs-root"
  if [ ! -x "${APPT_DIR}/AppRun" ]; then
    echo "==> Descargando appimagetool..."
    mkdir -p "${ROOT}/build/tools"
    curl -fsSL -o "${ROOT}/build/tools/appimagetool-x86_64.AppImage" \
      "https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage"
    chmod +x "${ROOT}/build/tools/appimagetool-x86_64.AppImage"
    (cd "${ROOT}/build/tools" && ./appimagetool-x86_64.AppImage --appimage-extract >/dev/null)
  fi
fi

VERSION="$(cat "${ROOT}/AppDir/usr/share/openmodelica-appimage/version")"
OUT_DIR="${ROOT}/out"
mkdir -p "${OUT_DIR}"
OUT_FILE="${OUT_DIR}/OpenModelica-${VERSION}-x86_64.AppImage"
rm -f "${OUT_FILE}" "${OUT_FILE}.zsync"

echo "==> Empaquetando ${OUT_FILE} (versión ${VERSION})..."
(
  cd "${OUT_DIR}"
  ARCH=x86_64 "${APPT_DIR}/AppRun" -n -u "${UPDATER_INFO}" \
    "${ROOT}/AppDir" "${OUT_FILE}"
)

if [ ! -f "${OUT_FILE}.zsync" ]; then
  echo "Error: appimagetool no generó ${OUT_FILE}.zsync (¿falta zsyncmake?)" >&2
  exit 1
fi

echo "==> Listo:"
ls -lh "${OUT_FILE}" "${OUT_FILE}.zsync"
echo "    Update info: ${UPDATER_INFO}"
