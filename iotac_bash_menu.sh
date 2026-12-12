#!/bin/bash
# Midea AC IR Control - Bash Menu
# Control remoto de aire acondicionado Midea usando códigos IR
# Proyecto: iot_ac - Rama cplusplus - Tag: v1.0.cplusplus

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Base de datos de códigos IR verificados contra lirc/lircd.conf
# Formato: 0x sF s 0 t m m (32-bit hexadecimal)
declare -A IR_CODES=(
    # Temperature 17°C
    ["17_auto_auto"]="0x1FE008F7"       ["17_cool_auto"]="0xBF4000FF"       ["17_cool_low"]="0x9F6000FF"
    ["17_cool_med"]="0x5FA000FF"       ["17_cool_high"]="0x3FC000FF"       ["17_heat_auto"]="0xBF400CF3"
    ["17_heat_low"]="0x9F600CF3"       ["17_heat_med"]="0x5FA00CF3"       ["17_heat_high"]="0x3FC00CF3"
    ["17_dry_auto"]="0x1FE004FB"       ["17_dry_low"]="0x1FE004FB"        ["17_fan_only_low"]="0x9F60E41B"
    ["17_fan_only_med"]="0x5FA0E41B"   ["17_fan_only_high"]="0x3FC0E41B"  ["17_off"]="off"

    # Temperature 18°C
    ["18_auto_auto"]="0x1FE010EF"       ["18_cool_auto"]="0xBF4010EF"       ["18_cool_low"]="0x9F6010EF"
    ["18_cool_med"]="0x5FA010EF"       ["18_cool_high"]="0x3FC010EF"      ["18_heat_auto"]="0xBF401CE3"
    ["18_heat_low"]="0x9F601CE3"       ["18_heat_med"]="0x5FA01CE3"       ["18_heat_high"]="0x3FC01CE3"
    ["18_dry_auto"]="0x1FE014EB"       ["18_dry_low"]="0x1FE014EB"        ["18_fan_only_low"]="0x9F60E41B"
    ["18_fan_only_med"]="0x5FA0E41B"   ["18_fan_only_high"]="0x3FC0E41B"  ["18_off"]="off"

    # Temperature 19°C
    ["19_auto_auto"]="0x1FE034CB"       ["19_cool_auto"]="0xBF4030CF"       ["19_cool_low"]="0x9F6030CF"
    ["19_cool_med"]="0x5FA030CF"       ["19_cool_high"]="0x3FC030CF"      ["19_heat_auto"]="0xBF403CC3"
    ["19_heat_low"]="0x9F603CC3"       ["19_heat_med"]="0x5FA03CC3"       ["19_heat_high"]="0x3FC03CC3"
    ["19_dry_auto"]="0x1FE034CB"       ["19_dry_low"]="0x1FE034CB"        ["19_fan_only_low"]="0x9F60E41B"
    ["19_fan_only_med"]="0x5FA0E41B"   ["19_fan_only_high"]="0x3FC0E41B"  ["19_off"]="off"

    # Temperature 20°C
    ["20_auto_auto"]="0x1FE024DB"       ["20_cool_auto"]="0xBF4020DF"       ["20_cool_low"]="0x9F6020DF"
    ["20_cool_med"]="0x5FA020DF"       ["20_cool_high"]="0x3FC020DF"      ["20_heat_auto"]="0xBF402CD3"
    ["20_heat_low"]="0x9F602CD3"       ["20_heat_med"]="0x5FA02CD3"       ["20_heat_high"]="0x3FC02CD3"
    ["20_dry_auto"]="0x1FE024DB"       ["20_dry_low"]="0x1FE024DB"        ["20_fan_only_low"]="0x9F60E41B"
    ["20_fan_only_med"]="0x5FA0E41B"   ["20_fan_only_high"]="0x3FC0E41B"  ["20_off"]="off"

    # Temperature 21°C
    ["21_auto_auto"]="0x1FE06897"       ["21_cool_auto"]="0xBF40609F"       ["21_cool_low"]="0x9F60609F"
    ["21_cool_med"]="0x5FA0609F"       ["21_cool_high"]="0x3FC0609F"      ["21_heat_auto"]="0xBF405CA3"
    ["21_heat_low"]="0x9F606C93"       ["21_heat_med"]="0x5FA05CA3"       ["21_heat_high"]="0x3FC05CA3"
    ["21_dry_auto"]="0x1FE024DB"       ["21_dry_low"]="0x1FE0649B"        ["21_dry_high"]="0x1FE0649B"
    ["21_fan_only_low"]="0x9F60E41B"   ["21_fan_only_med"]="0x5FA0E41B" ["21_fan_only_high"]="0x3FC0E41B"
    ["21_off"]="off"

    # Temperature 22°C
    ["22_auto_auto"]="0x1FE0748B"       ["22_cool_auto"]="0xBF40708F"       ["22_cool_low"]="0x9F60708F"
    ["22_cool_med"]="0x5FA0708F"       ["22_cool_high"]="0x3FC0708F"      ["22_heat_auto"]="0xBF407C83"
    ["22_heat_low"]="0x9F607C83"       ["22_heat_med"]="0x5FA07C83"       ["22_heat_high"]="0x3FC07C83"
    ["22_dry_auto"]="0x1FE0748B"       ["22_dry_low"]="0x1FE0748B"        ["22_dry_high"]="0x1FE0748B"
    ["22_fan_only_low"]="0x9F60E41B"   ["22_fan_only_med"]="0x5FA0E41B" ["22_fan_only_high"]="0x3FC0E41B"
    ["22_off"]="off"

    # Temperature 23°C
    ["23_auto_auto"]="0x1FE054AB"       ["23_cool_auto"]="0xBF4050AF"       ["23_cool_low"]="0x9F6050AF"
    ["23_cool_med"]="0x5FA050AF"       ["23_cool_high"]="0x3FC050AF"      ["23_heat_auto"]="0xBF405CA3"
    ["23_heat_low"]="0x9F605CA3"       ["23_heat_med"]="0x5FA05CA3"       ["23_heat_high"]="0x3FC05CA3"
    ["23_dry_auto"]="0x1FE054AB"       ["23_dry_low"]="0x1FE054AB"        ["23_dry_high"]="0x1FE054AB"
    ["23_fan_only_low"]="0x9F60E41B"   ["23_fan_only_med"]="0x5FA0E41B" ["23_fan_only_high"]="0x3FC0E41B"
    ["23_off"]="off"

    # Temperature 24°C
    ["24_auto_auto"]="0x1FE044BB"       ["24_cool_auto"]="0xBF4040BF"       ["24_cool_low"]="0x9F6040BF"
    ["24_cool_med"]="0x5FA040BF"       ["24_cool_high"]="0x3FC040BF"      ["24_heat_auto"]="0xBF404CB3"
    ["24_heat_low"]="0x9F604CB3"       ["24_heat_med"]="0x5FA04CB3"       ["24_heat_high"]="0x3FC04CB3"
    ["24_dry_auto"]="0x1FE044BB"       ["24_dry_low"]="0x1FE044BB"        ["24_dry_high"]="0x1FE044BB"
    ["24_fan_only_low"]="0x9F60E41B"   ["24_fan_only_med"]="0x5FA0E41B" ["24_fan_only_high"]="0x3FC0E41B"
    ["24_off"]="off"

    # Temperature 25°C
    ["25_auto_auto"]="0x1FE0C837"       ["25_cool_auto"]="0xBF40C03F"       ["25_cool_low"]="0x5FA000FF"
    ["25_cool_med"]="0x5FA0609F"       ["25_cool_high"]="0x3FC0609F"      ["25_heat_auto"]="0x5FA0CC33"
    ["25_heat_low"]="0x5FA00CF3"       ["25_heat_med"]="0x5FA0CC33"       ["25_heat_high"]="0x3FC0CC33"
    ["25_dry_auto"]="0x1FE0C43B"       ["25_dry_low"]="0x1FE0C43B"        ["25_dry_high"]="0x3FC0C43B"
    ["25_fan_only_low"]="0x9F60E41B"   ["25_fan_only_med"]="0x5FA0E41B" ["25_fan_only_high"]="0x3FC0E41B"
    ["25_off"]="off"

    # Temperature 26°C
    ["26_auto_auto"]="0x1FE0D42B"       ["26_cool_auto"]="0xBF40D02F"       ["26_cool_low"]="0x9F60D02F"
    ["26_cool_med"]="0x5FA0D02F"       ["26_cool_high"]="0x3FC0D02F"      ["26_heat_auto"]="0xBF40DC23"
    ["26_heat_low"]="0x9F60DC23"       ["26_heat_med"]="0x5FA0DC23"       ["26_heat_high"]="0x3FC0DC23"
    ["26_dry_auto"]="0x1FE0D42B"       ["26_dry_low"]="0x1FE0D42B"        ["26_dry_high"]="0x1FE0D42B"
    ["26_fan_only_low"]="0x9F60E41B"   ["26_fan_only_med"]="0x5FA0E41B" ["26_fan_only_high"]="0x3FC0E41B"
    ["26_off"]="off"

    # Temperature 27°C
    ["27_auto_auto"]="0x1FE0946B"       ["27_cool_auto"]="0xBF40906F"       ["27_cool_low"]="0x9F60906F"
    ["27_cool_med"]="0x5FA0906F"       ["27_cool_high"]="0x3FC0906F"      ["27_heat_auto"]="0xBF409C63"
    ["27_heat_low"]="0x9F609C63"       ["27_heat_med"]="0x5FA09C63"       ["27_heat_high"]="0x3FC09C63"
    ["27_dry_auto"]="0x1FE0946B"       ["27_dry_low"]="0x1FE0946B"        ["27_dry_high"]="0x1FE0946B"
    ["27_fan_only_low"]="0x9F60E41B"   ["27_fan_only_med"]="0x5FA0E41B" ["27_fan_only_high"]="0x3FC0E41B"
    ["27_off"]="off"

    # Temperature 28°C
    ["28_auto_auto"]="0x1FE0847B"       ["28_cool_auto"]="0xBF40807F"       ["28_cool_low"]="0x9F60807F"
    ["28_cool_med"]="0x5FA0807F"       ["28_cool_high"]="0x3FC0807F"      ["28_heat_auto"]="0xBF408C73"
    ["28_heat_low"]="0x9F608C73"       ["28_heat_med"]="0x5FA08C73"       ["28_heat_high"]="0x3FC08C73"
    ["28_dry_auto"]="0x1FE0847B"       ["28_dry_low"]="0x1FE0847B"        ["28_dry_high"]="0x3FC0847B"
    ["28_fan_only_low"]="0x9F60E41B"   ["28_fan_only_med"]="0x5FA0E41B" ["28_fan_only_high"]="0x3FC0E41B"
    ["28_off"]="off"

    # Temperature 29°C
    ["29_auto_auto"]="0x1FE0A45B"       ["29_cool_auto"]="0xBF40A05F"       ["29_cool_low"]="0x9F60A05F"
    ["29_cool_med"]="0x5FA0A05F"       ["29_cool_high"]="0x3FC0A05F"      ["29_heat_auto"]="0xBF40AC53"
    ["29_heat_low"]="0x9F60AC53"       ["29_heat_med"]="0x5FA0AC53"       ["29_heat_high"]="0x3FC0AC53"
    ["29_dry_auto"]="0x1FE0A45B"       ["29_dry_low"]="0x1FE0A45B"        ["29_dry_high"]="0x1FE0A45B"
    ["29_fan_only_low"]="0x9F60E41B"   ["29_fan_only_med"]="0x5FA0E41B" ["29_fan_only_high"]="0x3FC0E41B"
    ["29_off"]="off"

    # Temperature 30°C
    ["30_auto_auto"]="0x1FE0B847"       ["30_cool_auto"]="0xBF40BC43"       ["30_cool_low"]="0x9F60B04F"
    ["30_cool_med"]="0x5FA0BC4F"       ["30_cool_high"]="0x3FC0BC4F"      ["30_heat_auto"]="0xBF40BC43"
    ["30_heat_low"]="0x9F60BC43"       ["30_heat_med"]="0x5FA0BC43"       ["30_heat_high"]="0x3FC0BC43"
    ["30_dry_auto"]="0x1FE0B44B"       ["30_dry_low"]="0x1FE0B44B"        ["30_dry_high"]="0x3FC0BC4B"
    ["30_fan_only_low"]="0x9F60E41B"   ["30_fan_only_med"]="0x5FA0E41B" ["30_fan_only_high"]="0x3FC0E41B"
    ["30_off"]="off"
)

# Función para generar el código IR
generar_codigo() {
    local temp="$1"
    local modo="$2"
    local velocidad="$3"
    local key="${temp}_${modo}_${velocidad}"
    # Usar expansión de parámetros para obtener el valor
    valor="${IR_CODES[$key]}"
    echo "$valor"
}

# Función para enviar IR
enviar_ir() {
    local codigo="$1"
    if [ -z "$codigo" ] || [ "$codigo" = "off" ]; then
        if [ "$codigo" = "off" ]; then
            irsend SEND_ONCE mideaAC off
            return $?
        fi
        print_error "Código vacío"
        return 1
    fi
    
    irsend SEND_ONCE mideaAC "$codigo"
    return $?
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

print_section() {
    echo -e "${YELLOW}========================================${NC}"
    echo -e "${YELLOW}$1${NC}"
    echo -e "${YELLOW}========================================${NC}"
}

# Menú principal
mostrar_menu() {
    clear
    print_section "MIDEA AC IR CONTROL - MENU PRINCIPAL"
    echo ""
    echo "  1. Enviar código IR"
    echo "  2. Transmission continua (bucle)"
    echo "  3. Ver códigos disponibles"
    echo "  4. Salir"
    echo ""
}

# Opción 1: Enviar código IR
enviar_codigo() {
    # Mostrar códigos disponibles
    print_section "CÓDIGOS DISPONIBLES (muestra)"
    echo "  Temperatura 17°C: auto, cool, heat, dry, fan_only, off"
    echo "  Temperatura 24°C: auto, cool, heat, dry, fan_only, off"
    echo "  Temperatura 30°C: auto, cool, heat, dry, fan_only, off"
    echo ""
    
    read -p "Temperatura (17-30): " temp
    if ! [[ "$temp" =~ ^[0-9]+$ ]] || [ "$temp" -lt 17 ] || [ "$temp" -gt 30 ]; then
        print_error "Temperatura inválida (17-30)"
        read -p "Presione Enter para continuar..." && return
    fi
    
    read -p "Modo (auto/cool/heat/dry/fan_only/off): " modo
    modo=$(echo "$modo" | tr '[:upper:]' '[:lower:]')
    valid_modes=("auto" "cool" "heat" "dry" "fan_only" "off")
    valid=0
    for m in "${valid_modes[@]}"; do
        if [ "$modo" = "$m" ]; then
            valid=1
            break
        fi
    done
    if [ "$valid" -eq 0 ]; then
        print_error "Modo inválido"
        read -p "Presione Enter para continuar..." && return
    fi
    
    read -p "Velocidad del ventilador (auto/low/medium/high): " vel
    vel=$(echo "$vel" | tr '[:upper:]' '[:lower:]')
    valid_fans=("auto" "low" "medium" "high")
    valid=0
    for f in "${valid_fans[@]}"; do
        if [ "$vel" = "$f" ]; then
            valid=1
            break
        fi
    done
    if [ "$valid" -eq 0 ]; then
        print_error "Velocidad inválida"
        read -p "Presione Enter para continuar..." && return
    fi
    
    codigo=$(generar_codigo "$temp" "$modo" "$vel")
    if [ -z "$codigo" ]; then
        print_error "Código no disponible en la base de datos"
        read -p "Presione Enter para continuar..." && return
    fi
    
    echo -e "Código IR: ${codigo}"
    read -p "¿Enviar ahora? (s/n): " respuesta
    if [ "$respuesta" = "s" ] || [ "$respuesta" = "S" ]; then
        if enviar_ir "$codigo"; then
            print_success "IR enviado exitosamente"
        else
            print_error "Error al enviar IR (¿LIRC corriendo?)"
        fi
    fi
    read -p "Presione Enter para continuar..." && return
}

# Opción 2: Transmission continua
transmision_continua() {
    read -p "Temperatura (17-30): " temp
    if ! [[ "$temp" =~ ^[0-9]+$ ]] || [ "$temp" -lt 17 ] || [ "$temp" -gt 30 ]; then
        print_error "Temperatura inválida"
        read -p "Presione Enter para continuar..." && return
    fi
    
    read -p "Modo (auto/cool/heat/dry/fan_only/off): " modo
    modo=$(echo "$modo" | tr '[:upper:]' '[:lower:]')
    valid_modes=("auto" "cool" "heat" "dry" "fan_only" "off")
    valid=0
    for m in "${valid_modes[@]}"; do
        if [ "$modo" = "$m" ]; then
            valid=1
            break
        fi
    done
    if [ "$valid" -eq 0 ]; then
        print_error "Modo inválido"
        read -p "Presione Enter para continuar..." && return
    fi
    
    read -p "Velocidad del ventilador (auto/low/medium/high): " vel
    vel=$(echo "$vel" | tr '[:upper:]' '[:lower:]')
    valid_fans=("auto" "low" "medium" "high")
    valid=0
    for f in "${valid_fans[@]}"; do
        if [ "$vel" = "$f" ]; then
            valid=1
            break
        fi
    done
    if [ "$valid" -eq 0 ]; then
        print_error "Velocidad inválida"
        read -p "Presione Enter para continuar..." && return
    fi
    
    codigo=$(generar_codigo "$temp" "$modo" "$vel")
    if [ -z "$codigo" ]; then
        print_error "Código no disponible"
        read -p "Presione Enter para continuar..." && return
    fi
    
    echo -e "${YELLOW}Iniciando transmission continua de $codigo cada 0.5 segundos${NC}"
    echo -e "${YELLOW}Presione Ctrl+C para detener${NC}"
    echo ""
    
    # Bucle de transmission continua (patrón {1..10} del usuario)
    # Usando while true con contador como el ejemplo {1..10}
    contador=1
    while true; do
        # Ejemplo del patrón {1..10} solicitado
        for i in {1..5}; do
            irsend SEND_ONCE mideaAC "$codigo"
            if [ $? -eq 0 ]; then
                print_success "Enviado: $codigo (iteración $contador)"
            else
                print_error "Error al enviar (¿LIRC corriendo?)"
            fi
            contador=$((contador + 1))
            sleep 0.5
        done
        
        # Preguntar si continuar
        read -p "¿Continuar más iteraciones? (s/n): " continuar
        [ "$continuar" != "s" ] && [ "$continuar" != "S" ] && break
    done
}

# Opción 3: Ver códigos disponibles
ver_codigos() {
    clear
    print_section "CÓDIGOS IR DISPONIBLES PARA Midea AC"
    echo ""
    
    # Mostrar códigos por temperatura
    for temp in 17 20 25 30; do
        echo -e "  --- Temperatura ${temp}°C ---"
        # Buscar códigos para esta temperatura
        for key in "${!IR_CODES[@]}"; do
            if [[ "$key" == "${temp}_"* ]]; then
                # Extraer modo y velocidad
                IFS='_' read -ra partes <<< "$key"
                modo="${partes[1]}"
                fan="${partes[2]}"
                codigo="${IR_CODES[$key]}"
                # Mostrar formateado
                printf "      %2d° - %8s - %4s: %s\n" "$temp" "$modo" "$fan" "$codigo"
            fi
        done
    done
    
    echo ""
    # Mostrar códigos especiales
    echo -e "  --- Comandos Especiales ---"
    for key in "${!IR_CODES[@]}"; do
        if [[ "$key" == *_off ]]; then
            echo "      OFF: ${IR_CODES[$key]}"
        fi
    done
    
    echo ""
    read -p "Presione Enter para continuar..." && return
}

# Función principal
main() {
    while true; do
        mostrar_menu
        read -p "Seleccione una opción (1-5): " opcion
        
        case $opcion in
            1) enviar_codigo ;;
            2) transmision_continua ;;
            3) ver_codigos ;;
            5) 
                echo -e "${GREEN}Saliendo... Hasta luego!${NC}"
                exit 0 ;;
            *) print_error "Opción no válida"; sleep 1 ;;
        esac
    done
}

# Ejecutar función principal
main