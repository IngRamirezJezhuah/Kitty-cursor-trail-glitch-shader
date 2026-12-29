#!/bin/bash 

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

instalar_con_sudo() {
  echo "${vrd} [3/4] Instalando Kitty ..."
}

if esta_instalado ; then
  echo "[✔] kitty Ya esta instalado "
else 
  instalar_con_sudo curl -L https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin launch=n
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
  echo -e "${rojo} No se encontro archivo de configuracion (.bashrc o .zshrc) ${nc}"
  exit 1
fi

#============================================
#       IMPLEMENTACION DEL SCRIPT           |
#============================================

ORIGEN="$(dirname "$0")"
DESTINO="$HOME/.config/kitty"

mkdir $DESTINO

if [ -d "$ORIGEN" ]; then
  cp -rf "$ORIGEN"/* "$DESTINO/"
  echo -e "${verde} Archivos del widget copados a $DESTINO ${nc}"
else
  echo -e "${amarillo} Aviso: No se encontro la carpeta de origen $ORIGEN para copiar ${nc}"
fi

LINEA_WIDGET="source $DESTINO/"

if ! grep -q "$LINEA_WIDGET" "$CONF_FILE"; then
  echo -e "\n# GlitchShader Integration\n$LINEA_WIDGET" >> "$CONF_FILE"
  echo -e "${verde} !Integracion comlpetada en tu $SHELL_NAME ! ${nc}"
else 
  echo -e "${azul} El widget ya estaba integrado en tu $SHELL_NAME ${nc}"
fi

sleep 1

echo -e "${verde}==================================================${nc}"
echo -e "${azul}   Instalación de Glitch-Cursor Finalizada   ${nc}"
echo -e "${verde}==================================================${nc}"


