#!/bin/bash
# Script para ejecutar el menú Python de Midea AC
# Configura entorno virtual y ejecuta ir_menu.py

# Colores para output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}Midea AC IR Control - Python Menu${NC}"
echo -e="${GREEN}========================================${NC}"
echo ""

# Verificar si python3 está disponible
if ! command -v python3 &> /dev/null; then
    echo -e "${YELLOW}python3 no está instalado${NC}"
    exit 1
fi

# Rutas absolutas (el script está en /mnt/disk/src/raspberry_src/LIRC/iot_ac/script_tools/)
SCRIPT ABSOLUTE PATH="/mnt/disk/src/raspberry_src/LIRC/iot_ac/script_tools/ejecutar_python.sh"
PROJECT_DIR="/mnt/disk/src/raspberry_src/LIRC/iot_ac"
VENV_PATH="$PROJECT_DIR/venv"

# Crear entorno virtual si no existe
if [ ! -d "$VENV_PATH" ]; then
    echo -e "${YELLOW}Creando entorno virtual...${NC}"
    python3 -m venv "$VENV_PATH"
    if [ $? -ne 0 ]; then
        echo -e "${YELLOW}Error al crear el entorno virtual${NC}"
        exit 1
    fi
    echo -e "${GREEN}Entorno virtual creado exitosamente${NC}"
    echo ""
fi

# Activar entorno virtual
echo -e "${YELLOW}Activando entorno virtual...${NC}"
source "$VENV_PATH/bin/activate"

# Instalar dependencias si es necesario
echo -e "${YELLOW}Verificando dependencias...${NC}"
pip install -q paho-mqtt 2>/dev/null || echo -e "${YELLOW}Advertencia: paho-mqtt no instalado${NC}"

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}Ejecutando menú Python...${NC}"
echo -e="${GREEN}========================================${NC}"
echo ""

# Ejecutar el menú Python (usando ruta absoluta)
cd "$PROJECT_DIR"
python3 ir_menu.py

# Desactivar entorno virtual al salir
deactivate

echo ""
echo -e "${GREEN}Menú finalizado${NC}"