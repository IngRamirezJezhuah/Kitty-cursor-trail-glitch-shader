#/bin/bash 

#========================================
#   INSTALADOR DEL CURSOR DE KITTY
#         Y KITTY 0.49
#           DJSX4N DOT
# =======================================

#=============
# Colores
#=============

vrd="\033[0;32m"
azul="\033[0;34m"
am="\033[1;33m"
rj="\033[1;31m"
nc="\033[0m"

echo -e "${vrd}================================================================${nc}"
echo -e "${azul}
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⣾⣿⣷⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣦⣄⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠿⢻⣿⣿⣿⣿⣷⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠂⠀⠀⠀⠈⣟⣻⣿⣿⣿⣿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣤⣿⣿⡿⣿⣿⣿⣿⣿⣿⣿⣿⣟⠛⠿⣿⣭⡁⠁⠀⢀⣄⣀⡀⠐⣿⣿⣿⣿⣿⣿⣧⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣼⣿⣿⣿⢇⣿⣿⣿⣿⣿⠿⢿⡿⢿⡙⠿⣭⡻⣯⣼⣿⣿⣿⣿⣿⣿⣷⣿⣿⣿⣿⣿⣿⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⢰⣾⣿⡿⣿⣿⣿⡏⠛⠛⣟⠛⠁⠀⠀⡇⠀⠙⠆⣀⠈⠛⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣦⡀⣀⡀⠀⠀⠀⠀⠀⣠⣴⡾⠃⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣀⣀⣤⣴⣾⣿⠟⢋⣴⣿⣿⣿⣷⢠⣸⣼⡄⢀⣠⣶⣽⣶⣶⣦⣌⣻⣷⣶⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠋⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠉⠉⠀⠉⠀⠀⠀⣼⣷⣿⣿⣿⣿⣿⣿⣿⣷⣿⣿⣿⣿⣿⠿⡿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠏⠁⠀⢀⣤⣤⣤⡴
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣾⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⠙⢺⣽⠿⣟⣿⠿⠿⠿⠿⠿⠿⢛⣩⣵⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣭⣶⣶⣶⣾⠟⠛⠋⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢘⣏⣾⣿⣿⣿⣿⣿⣿⠹⣿⣿⣿⣿⣿⣿⣿⠀⣤⢏⣼⣿⣿⣥⣤⣤⣤⡴⠀⠀⠉⠙⠛⠛⠛⠛⠛⠛⡻⣟⣩⣯⣿⣿⣿⣋⣉⣀⣤⡆⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣨⣿⣿⣿⣿⣿⣿⣿⣿⣱⣮⣿⣿⣿⣿⣿⣿⡿⢿⡿⠩⣿⣿⡿⣧⠏⢱⣶⣦⣤⣤⣤⣤⣤⣤⣶⣶⣷⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠋⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠛⢻⣿⣿⣿⣿⣿⡷⡜⢀⡠⢄⢠⡴⠏⠀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠟⠁⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⣹⡏⠀⢻⣿⣿⣿⣿⣿⣿⢦⠀⠉⠟⢟⣿⣿⣷⣄⠉⠀⠀⠉⠲⠔⠛⣽⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣶⣶⣶⠆⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣧⡿⠀⢀⣴⣿⣿⣿⣿⣿⣿⡦⠟⠀⠸⢄⠈⠙⠟⠿⣧⠀⠀⠀⠀⠀⢠⣿⠇⣻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⣣⣴⡤⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣇⢀⣴⠟⠻⠟⢸⣿⣿⣿⣿⣧⠀⠀⠀⠘⡄⢀⠀⠀⠀⠀⠀⠀⠀⠴⠋⠋⠀⢸⣿⣿⣿⣿⣿⣿⣿⠿⣿⣿⣿⣿⣿⣿⣿⣾⠟⠉⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢿⣮⣁⣤⠀⣀⣾⣿⣿⣿⣿⣿⣧⡀⠀⠀⠈⢫⠉⠉⠉⠖⠀⠀⠀⠀⢀⠜⠁⢸⣿⣿⣿⣿⣿⣿⣿⣿⣄⠀⠀⠀⠀⠙⢿⡏⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣬⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣦⡄⠀⠈⡀⠀⠀⠀⠀⢀⣤⡾⠋⠀⠀⢸⣿⣿⣿⣿⢿⣿⣿⣿⣿⣦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣄⡀⢻⣿⣿⣿⡿⠿⣿⣿⣿⣿⣿⣿⣿⣷⣦⣱⠀⣀⣴⣶⣿⠟⠁⠀⠀⢀⣼⣿⣻⣿⡟⢷⣬⠛⠛⠛⢿⡿⣶⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣭⡿⣿⣿⣋⡹⠶⠟⠛⠻⠟⠋⠉⢸⣿⡿⠛⠙⣿⣿⣿⣿⣯⣴⣶⣿⣿⣿⡿⣿⣀⣿⣅⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣠⣀⣀⣠⣤⣤⣶⣶⣿
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠻⣿⣿⣷⣦⣤⣀⠀⠀⠀⠛⠋⠀⢀⠀⠛⣿⣿⡟⠛⠛⠋⠉⠀⠀⡀⢘⣿⣿⣿⣿⣴⣄⣤⣤⣤⣷⣶⡿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢿⣿⣿⣿⣿⣿⣿⣶⣶⣦⣶⣾⣿⣿⠿⠛⠁⠀⠀⠀⣀⢄⣮⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠟⠛
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠉⠁⠀⠀⢀⡤⠤⣬⣾⣿⣿⣿⣿⣿⣿⣿⡿⣛⣭⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠋⠁⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⢿⣿⣿⣿⣿⡏⠀⠀⢀⡠⠖⢁⣤⣾⣿⣿⣿⣿⣿⠿⣟⣩⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠋⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢴⣿⣿⣿⣿⡜⣿⣿⣿⡿⠋⠉⠉⢁⢠⣾⣿⣿⣿⡿⢟⣛⣯⣵⣾⡿⣻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣆⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣄⣿⣿⣿⣿⢿⣷⢻⣿⣿⠇⠀⢠⣠⣿⡿⣟⣯⣯⣷⣾⣿⣿⠛⣩⣾⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⡀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣼⣿⣿⣿⣿⣿⢸⣿⡟⣿⡏⣠⣴⣻⣽⣾⣿⣿⢿⡿⣿⡯⠟⢠⡼⠟⣳⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣼⣿⣷⣿⣿⣿⣟⡹⡟⢻⣿⠵⠚⠛⠉⠀⣰⠊⠀⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣤⣄⣀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣛⡻⣿⣿⣿⠣⣄⣈⣀⣀⣀⣄⣠⠴⠋⢁⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷
⣄⡀⠀⠀⠀⠀⢀⣤⣦⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⢿⣿⣿⣟⣯⠙⣿⣿⣷⣦⣀⡀⠀⠨⠡⣀⣤⣴⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣷⣦⡄⡀⠀⢛⣿⣿⣿⣿⡿⠿⠛⠛⠋⠙⣀⣴⣿⣿⣿⡜⢻⣯⡀⠀⠉⠉⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⣶⣿⡿⠛⠉⠁⠀⠀⠀⠀⠀⠀⠉⠉⣾⣿⣿⡿⡄⠈⠋⠁⠀⠀⠀⠀⠹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⣿⣿⣿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣄⣼⣿⣿⣿⣷⡅⠀⠀⠀⠀⠀⠀⠀⠀⠈⠉⡍⢭⣉⣭⣽⣿⣿⣿⣿⣿⣿⠟⠀⠀⠹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
⣿⣿⡿⠏⠁⠀⠀⠀⠀⠀⠀⢀⣀⣠⣤⣴⣿⣿⣿⣿⣿⣿⣿⣿⣷⣤⣤⣤⣴⣶⣶⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⠀⠀⠀⠉⠛⠛⠛⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿${nc}"
echo -e "${am}                 instalador KittyCursor" 
echo -e "${vrd}================================================================${nc}"

#======================
#VALIDACION Y PERMISOS
#======================

echo -e "${vrd}[1/4]"
echo -e "${am} Verificacion de autorizacion..."
echo -ne "${azul} ¿Deseas instalar las dependencias necesarias? (y/n): "
read -r respuesta
sleep 1

if [[ ! "$respuesta" =~ ^[SsyY]$ ]]; then
  echo -e "${azul} Instalacion cancelada... "
  echo -e "${am}!Adios  Y(˶˃ ᵕ ˂˶)Y !"
  exit
fi 

echo -e "${azul} Verificando privilegios de instalacion"
sleep 1

if [ "$EUID" -ne 0 ]; then 
  echo -e "${vrd}[2/4]"
  echo -e "${vrd}Se requiere privilegios avanzados, porfavor, ingrese su contraseña: "
  sudo -v || exit 1
fi 
sleep 1

# ======================
# INSTALAR KITTY 0.49 
#    O SUPERIOR
# ======================

esta_instalado() {
  command -v "$1" >/dev/null 2>&1
}

kitty_version_valida() {
  local ver 
  ver=$(kitty --version 2>/dev/null | awk '{print $2}')
  [ -n "$ver" ] && [ "$(printf '%s\n' "0.49.0" "$ver" | sort -V | head -n1)" = "0.49.0" ]
} 

echo -e "${vrd}[2/4] Verificando Kitty (>= 0.49.0)...${nc}"
if esta_instalado kitty && kitty_version_valida; then
  echo -e "${vrd}[✔] kitty $(kitty --version | awk '{print $2}') ya esta instalado. ${nc}"
else 
  echo -e "${vrd}[3/4] Instalanod kitty...${nc}"
  if ! esta_instalado curl; then 
    echo -e "${rj} Error: 'curl' es necesario para instalar Kitty.${nc}"
    exit 1
  fi 
  curl -L https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/sti launch=n || exit 1
  mkdir -p "$HOME/.local/bin"
  ln -sf "$HOME/.local/kitty.app/bin/kitty" "$HOME/.local/bin/kitty"
  ln -sf "$HOME/.local/kitty.app/bin/kitten" "$HOME/.local/bin/kitten"
fi 

sleep 1

echo -e "${vrd}=================================================="
echo -e "${azul}        !Dependencias Instaladas¡"
echo -e "${vrd}=================================================="
sleep 1
echo -e "${am} [4/4] Integrando a la terminal..."
sleep 1

#============================================
#       CONFIG SEGUN QUE SHELL HAYA         |
#============================================
if [ -f "$HOME/.zshrc" ]; then
  CONF_FILE="$HOME/.zshrc"
  SHELL_NAME="Zsh"
  echo -e "${azul} Se detecto $SHELL_NAME en $CONF_FILE ${nc}"
elif [ -f "$HOME/.bashrc" ]; then
  CONF_FILE="$HOME/.bashrc"
  SHELL_NAME="Bash"
  echo -e "${azul} Se detecto $SHELL_NAME en $CONF_FILE ${nc}"
else
  echo -e "${am} No se encontr .bashrc ni .zshrc, se omitira la configuracion de PATH ${nc}"
  CONF_FILE=""
fi

#============================================
#       IMPLEMENTACION DEL SCRIPT           |
#============================================

ORIGEN="$(cd "$(dirname "$0")" && pwd)"
DESTINO="$HOME/.config/kitty"

mkdir -p "$DESTINO/shaders" "$DESTINO/kitty-themes"

if [ -d "$ORIGEN" ]; then
  [ -f "$DESTINO/kitty.conf" ] && cp "$DESTINO/kitty.conf" "$DESTINO/kitty.conf.bak"
  cp -rf "$ORIGEN/shaders/"* "$DESTINO/shaders/"
  cp -rf "$ORIGEN/kitty-themes/"* "$DESTINO/kitty-themes/"
  [ -f "$ORIGEN/wallust.conf" ] && cp -f "$ORIGEN/wallust.conf" "$DESTINO/wallust.conf"
  [ -f "$ORIGEN/kitty.conf" ] && cp -f "$ORIGEN/kitty.conf" "$DESTINO/kitty.conf"
  echo -e "${vrd} Archivos de shader y configuracion copados a $DESTINO ${nc}"
else
  echo -e "${am} Aviso: No se encontro la carpeta de origen $ORIGEN para copiar ${nc}"
fi

if [ -n "$CONF_FILE" ]; then
  # shellcheck disable=SC2016
  LINEA_PATH='export PATH="$HOME/.local/bin:$PATH"'
  # shellcheck disable=SC2016
  if ! grep -Fq '$HOME/.local/bin' "$CONF_FILE"; then
    echo -e "\n# Kitty local bin\n$LINEA_PATH" >> "$CONF_FILE"
    echo -e "${vrd} !PATH actualizado en tu $SHELL_NAME ! ${nc}"
  else
    echo -e "${azul} ~/.local/bin ya estaba configurado en tu $SHELL_NAME ${nc}"
  fi 
fi

sleep 1

echo -e "${vrd}==================================================${nc}"
echo -e "${azul}   Instalación de Glitch-Cursor Finalizada   ${nc}"
echo -e "${vrd}==================================================${nc}"


