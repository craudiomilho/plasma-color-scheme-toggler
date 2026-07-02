#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════════
#  install.sh – Instala o plasmoid Color Scheme Toggler
#  Usage: ./install.sh          → instala para o usuário atual
#         ./install.sh --system → instala para todos os usuários
# ═══════════════════════════════════════════════════════════════

set -euo pipefail

PLASMOID_NAME="com.github.opencode.colorschemetoggler-v4"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC="${SCRIPT_DIR}"

detect_plasma_version() {
    if command -v plasmashell &>/dev/null; then
        local ver
        ver=$(plasmashell --version 2>/dev/null || echo "0")
        echo "${ver}"
    fi
}

install_user() {
    local dest="${HOME}/.local/share/plasma/plasmoids/${PLASMOID_NAME}"
    echo "→ Instalando para o usuário atual em: ${dest}"
    rm -rf "${dest}"
    cp -r "${SRC}" "${dest}"
    echo "✓ Instalado."
    echo ""
    echo "  Para aplicar, reinicie o Plasma:"
    echo "    plasmashell --replace &>/dev/null &"
    echo "    # ou"
    echo "    systemctl restart --user plasma-plasmashell"
    echo ""
    echo "  Depois clique com botão direito no painel → Adicionar Widgets"
    echo "  e procure por 'Color Scheme Toggler'."
    echo ""

    # Check for executable data engine (needed for Plasma 6)
    if command -v plasmashell &>/dev/null; then
        local pver
        pver=$(plasmashell --version 2>/dev/null | grep -oP '\d+' | head -1 || echo "0")
        if [ "${pver}" -ge 6 ] 2>/dev/null; then
            echo "⚠ Plasma 6 detectado. O widget usa o 'executable' DataEngine."
            echo "  Se o botão não funcionar, instale o pacote de compatibilidade:"
            echo "    • Arch/Manjaro:  sudo pacman -S plasma5support"
            echo "    • Fedora:        sudo dnf install plasma5support"
            echo "    • Ubuntu/Debian: sudo apt install plasma5-support"
            echo "    • openSUSE:      sudo zypper install plasma5support"
        fi
    fi
}

install_system() {
    local dest="/usr/share/plasma/plasmoids/${PLASMOID_NAME}"
    echo "→ Instalando para todos os usuários em: ${dest}"
    sudo rm -rf "${dest}"
    sudo cp -r "${SRC}" "${dest}"
    echo "✓ Instalado globalmente."
}

update_plasmoid() {
    echo "→ Reiniciando o Plasma..."
    kquitapp6 plasmashell 2>/dev/null || kquitapp5 plasmashell 2>/dev/null || true
    sleep 1
    plasmashell --replace &>/dev/null &
    disown
    echo "✓ Plasma reiniciado."
}

case "${1:-}" in
    --system)
        install_system
        ;;
    --restart)
        update_plasmoid
        ;;
    *)
        install_user
        ;;
esac
