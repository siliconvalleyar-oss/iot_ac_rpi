#!/usr/bin/env python3
"""
Midea AC IR Control - Python Menu
Control remoto de aire acondicionado Midea usando códigos IR.

Proyecto: iot_ac
Rama: cplusplus - Tag: v1.0.cplusplus

Funcionalidades:
- Enviar códigos IR a un aire acondicionado Midea
- Seleccionar temperatura (17-30°C)
- Seleccionar modo (auto, cool, heat, dry, fan_only, off)
- Seleccionar velocidad del ventilador (auto, low, medium, high)
- Transmission continua o individual
- Ver códigos disponibles
"""

import subprocess
import time
import sys

# Base de datos de códigos IR verificados contra lirc/lircd.conf
# Formato: 0x sF s 0 t m m (32-bit hexadecimal)
IR_CODES = {
    # Temperature 17°C
    "17_auto_auto": "0x1FE008F7",
    "17_cool_auto": "0xBF4000FF",
    "17_cool_low": "0x9F6000FF",
    "17_cool_med": "0x5FA000FF",
    "17_cool_high": "0x3FC000FF",
    "17_heat_auto": "0xBF400CF3",
    "17_heat_low": "0x9F600CF3",
    "17_heat_med": "0x5FA00CF3",
    "17_heat_high": "0x3FC00CF3",
    "17_dry_auto": "0x1FE004FB",
    "17_dry_low": "0x1FE004FB",
    "17_fan_only_low": "0x9F60E41B",
    "17_fan_only_med": "0x5FA0E41B",
    "17_fan_only_high": "0x3FC0E41B",
    "17_off": "off",

    # Temperature 18°C
    "18_auto_auto": "0x1FE010EF",
    "18_cool_auto": "0xBF4010EF",
    "18_cool_low": "0x9F6010EF",
    "18_cool_med": "0x5FA010EF",
    "18_cool_high": "0x3FC010EF",
    "18_heat_auto": "0xBF401CE3",
    "18_heat_low": "0x9F601CE3",
    "18_heat_med": "0x5FA01CE3",
    "18_heat_high": "0x3FC01CE3",
    "18_dry_auto": "0x1FE014EB",
    "18_dry_low": "0x1FE014EB",
    "18_fan_only_low": "0x9F60E41B",
    "18_fan_only_med": "0x5FA0E41B",
    "18_fan_only_high": "0x3FC0E41B",
    "18_off": "off",

    # Temperature 19°C
    "19_auto_auto": "0x1FE034CB",
    "19_cool_auto": "0xBF4030CF",
    "19_cool_low": "0x9F6030CF",
    "19_cool_med": "0x5FA030CF",
    "19_cool_high": "0x3FC030CF",
    "19_heat_auto": "0xBF403CC3",
    "19_heat_low": "0x9F603CC3",
    "19_heat_med": "0x5FA03CC3",
    "19_heat_high": "0x3FC03CC3",
    "19_dry_auto": "0x1FE034CB",
    "19_dry_low": "0x1FE034CB",
    "19_fan_only_low": "0x9F60E41B",
    "19_fan_only_med": "0x5FA0E41B",
    "19_fan_only_high": "0x3FC0E41B",
    "19_off": "off",

    # Temperature 20°C
    "20_auto_auto": "0x1FE024DB",
    "20_cool_auto": "0xBF4020DF",
    "20_cool_low": "0x9F6020DF",
    "20_cool_med": "0x5FA020DF",
    "20_cool_high": "0x3FC020DF",
    "20_heat_auto": "0xBF402CD3",
    "20_heat_low": "0x9F602CD3",
    "20_heat_med": "0x5FA02CD3",
    "20_heat_high": "0x3FC02CD3",
    "20_dry_auto": "0x1FE024DB",
    "20_dry_low": "0x1FE024DB",
    "20_dry_high": "0x1FE024DB",
    "20_fan_only_low": "0x9F60E41B",
    "20_fan_only_med": "0x5FA0E41B",
    "20_fan_only_high": "0x3FC0E41B",
    "20_off": "off",

    # Temperature 21°C
    "21_auto_auto": "0x1FE06897",
    "21_cool_auto": "0xBF40609F",
    "21_cool_low": "0x9F60609F",
    "21_cool_med": "0x5FA0609F",
    "21_cool_high": "0x3FC0609F",
    "21_heat_auto": "0xBF405CA3",
    "21_heat_low": "0x9F606C93",
    "21_heat_med": "0x5FA05CA3",
    "21_heat_high": "0x3FC05CA3",
    "21_dry_auto": "0x1FE024DB",
    "21_dry_low": "0x1FE0649B",
    "21_dry_high": "0x1FE0649B",
    "21_fan_only_low": "0x9F60E41B",
    "21_fan_only_med": "0x5FA0E41B",
    "21_fan_only_high": "0x3FC0E41B",
    "21_off": "off",

    # Temperature 22°C
    "22_auto_auto": "0x1FE0748B",
    "22_cool_auto": "0xBF40708F",
    "22_cool_low": "0x9F60708F",
    "22_cool_med": "0x5FA0708F",
    "22_cool_high": "0x3FC0708F",
    "22_heat_auto": "0xBF407C83",
    "22_heat_low": "0x9F607C83",
    "22_heat_med": "0x5FA07C83",
    "22_heat_high": "0x3FC07C83",
    "22_dry_auto": "0x1FE0748B",
    "22_dry_low": "0x1FE0748B",
    "22_dry_high": "0x1FE0748B",
    "22_fan_only_low": "0x9F60E41B",
    "22_fan_only_med": "0x5FA0E41B",
    "22_fan_only_high": "0x3FC0E41B",
    "22_off": "off",

    # Temperature 23°C
    "23_auto_auto": "0x1FE054AB",
    "23_cool_auto": "0xBF4050AF",
    "23_cool_low": "0x9F6050AF",
    "23_cool_med": "0x5FA050AF",
    "23_cool_high": "0x3FC050AF",
    "23_heat_auto": "0xBF405CA3",
    "23_heat_low": "0x9F605CA3",
    "23_heat_med": "0x5FA05CA3",
    "23_heat_high": "0x3FC05CA3",
    "23_dry_auto": "0x1FE054AB",
    "23_dry_low": "0x1FE054AB",
    "23_dry_high": "0x1FE054AB",
    "23_fan_only_low": "0x9F60E41B",
    "23_fan_only_med": "0x5FA0E41B",
    "23_fan_only_high": "0x3FC0E41B",
    "23_off": "off",

    # Temperature 24°C
    "24_auto_auto": "0x1FE044BB",
    "24_cool_auto": "0xBF4040BF",
    "24_cool_low": "0x9F6040BF",
    "24_cool_med": "0x5FA040BF",
    "24_cool_high": "0x3FC040BF",
    "24_heat_auto": "0xBF404CB3",
    "24_heat_low": "0x9F604CB3",
    "24_heat_med": "0x5FA04CB3",
    "24_heat_high": "0x3FC04CB3",
    "24_dry_auto": "0x1FE044BB",
    "24_dry_low": "0x1FE044BB",
    "24_dry_high": "0x1FE044BB",
    "24_fan_only_low": "0x9F60E41B",
    "24_fan_only_med": "0x5FA0E41B",
    "24_fan_only_high": "0x3FC0E41B",
    "24_off": "off",

    # Temperature 25°C
    "25_auto_auto": "0x1FE0C837",
    "25_cool_auto": "0xBF40C03F",
    "25_cool_low": "0x5FA000FF",
    "25_cool_med": "0x5FA0609F",
    "25_cool_high": "0x3FC0609F",
    "25_heat_auto": "0x5FA0CC33",
    "25_heat_low": "0x5FA00CF3",
    "25_heat_med": "0x5FA0CC33",
    "25_heat_high": "0x3FC0CC33",
    "25_dry_auto": "0x1FE0C43B",
    "25_dry_low": "0x1FE0C43B",
    "25_dry_high": "0x3FC0C43B",
    "25_fan_only_low": "0x9F60E41B",
    "25_fan_only_med": "0x5FA0E41B",
    "25_fan_only_high": "0x3FC0E41B",
    "25_off": "off",

    # Temperature 26°C
    "26_auto_auto": "0x1FE0D42B",
    "26_cool_auto": "0xBF40D02F",
    "26_cool_low": "0x9F60D02F",
    "26_cool_med": "0x5FA0D02F",
    "26_cool_high": "0x3FC0D02F",
    "26_heat_auto": "0xBF40DC23",
    "26_heat_low": "0x9F60DC23",
    "26_heat_med": "0x5FA0DC23",
    "26_heat_high": "0x3FC0DC23",
    "26_dry_auto": "0x1FE0D42B",
    "26_dry_low": "0x1FE0D42B",
    "26_dry_high": "0x1FE0D42B",
    "26_fan_only_low": "0x9F60E41B",
    "26_fan_only_med": "0x5FA0E41B",
    "26_fan_only_high": "0x3FC0E41B",
    "26_off": "off",

    # Temperature 27°C
    "27_auto_auto": "0x1FE0946B",
    "27_cool_auto": "0xBF40906F",
    "27_cool_low": "0x9F60906F",
    "27_cool_med": "0x5FA0906F",
    "27_cool_high": "0x3FC0906F",
    "27_heat_auto": "0xBF409C63",
    "27_heat_low": "0x9F609C63",
    "27_heat_med": "0x5FA09C63",
    "27_heat_high": "0x3FC09C63",
    "27_dry_auto": "0x1FE0946B",
    "27_dry_low": "0x1FE0946B",
    "27_dry_high": "0x1FE0946B",
    "27_fan_only_low": "0x9F60E41B",
    "27_fan_only_med": "0x5FA0E41B",
    "27_fan_only_high": "0x3FC0E41B",
    "27_off": "off",

    # Temperature 28°C
    "28_auto_auto": "0x1FE0847B",
    "28_cool_auto": "0xBF40807F",
    "28_cool_low": "0x9F60807F",
    "28_cool_med": "0x5FA0807F",
    "28_cool_high": "0x3FC0807F",
    "28_heat_auto": "0xBF408C73",
    "28_heat_low": "0x9F608C73",
    "28_heat_med": "0x5FA08C73",
    "28_heat_high": "0x3FC08C73",
    "28_dry_auto": "0x1FE0847B",
    "28_dry_low": "0x1FE0847B",
    "28_dry_high": "0x3FC0847B",
    "28_fan_only_low": "0x9F60E41B",
    "28_fan_only_med": "0x5FA0E41B",
    "28_fan_only_high": "0x3FC0E41B",
    "28_off": "off",

    # Temperature 29°C
    "29_auto_auto": "0x1FE0A45B",
    "29_cool_auto": "0xBF40A05F",
    "29_cool_low": "0x9F60A05F",
    "29_cool_med": "0x5FA0A05F",
    "29_cool_high": "0x3FC0A05F",
    "29_heat_auto": "0xBF40AC53",
    "29_heat_low": "0x9F60AC53",
    "29_heat_med": "0x5FA0AC53",
    "29_heat_high": "0x3FC0AC53",
    "29_dry_auto": "0x1FE0A45B",
    "29_dry_low": "0x1FE0A45B",
    "29_dry_high": "0x1FE0A45B",
    "29_fan_only_low": "0x9F60E41B",
    "29_fan_only_med": "0x5FA0E41B",
    "29_fan_only_high": "0x3FC0E41B",
    "29_off": "off",

    # Temperature 30°C
    "30_auto_auto": "0x1FE0B847",
    "30_cool_auto": "0xBF40BC43",
    "30_cool_low": "0x9F60B04F",
    "30_cool_med": "0x5FA0BC4F",
    "30_cool_high": "0x3FC0BC4F",
    "30_heat_auto": "0xBF40BC43",
    "30_heat_low": "0x9F60BC43",
    "30_heat_med": "0x5FA0BC43",
    "30_heat_high": "0x3FC0BC43",
    "30_dry_auto": "0x1FE0B44B",
    "30_dry_low": "0x1FE0B44B",
    "30_dry_high": "0x3FC0BC4B",
    "30_fan_only_low": "0x9F60E41B",
    "30_fan_only_med": "0x5FA0E41B",
    "30_fan_only_high": "0x3FC0E41B",
    "30_off": "off",
}


def generar_codigo(temperatura, modo, velocidad) -> str:
    """Genera la clave de código IR a partir de los parámetros."""
    key = f"{temperatura}_{modo}_{velocidad}"
    return IR_CODES.get(key, None)


def enviar_ir(codigo: str) -> bool:
    """Envía el código IR usando irsend."""
    try:
        resultado = subprocess.run(
            ["irsend", "SEND_ONCE", "mideaAC", codigo],
            capture_output=True, text=True, timeout=5
        )
        if resultado.returncode == 0:
            return True
        else:
            print(f"Error al enviar IR: {resultado.stderr.strip()}")
            return False
    except subprocess.TimeoutExpired:
        print("Error: Timeout al enviar IR command")
        return False
    except FileNotFoundError:
        print("Error: irsend no encontrado. Asegúrese de que LIRC esté instalado.")
        return False


def mostrar_menu_principal() -> None:
    """Muestra el menú principal de opciones."""
    print("\n" + "=" * 60)
    print("   MIDEA AC IR CONTROL - Menú Principal")
    print("=" * 60)
    print("  1. Enviar código IR")
    print("  2. Transmission continua")
    print("  3. Ver códigos disponibles")
    print("  4. Configuración rápida")
    print("  5. Salir")
    print("=" * 60)


def mostrar_codigos_disponibles() -> None:
    """Muestra todos los códigos IR disponibles organizados."""
    print("\n" + "=" * 60)
    print("   CÓDIGOS IR DISPONIBLES PARA Midea AC")
    print("=" * 60)
    print("  Estructura: TEMPERATURA_MODOS_VELOCIDAD")
    print()
    
    temperaturas = sorted(set(key.split("_")[0] for key in IR_CODES.keys()))
    
    for temp in temperaturas:
        print(f"  --- Temperatura {temp}°C ---")
        for key, codigo in sorted(IR_CODES.items()):
            if key.startswith(temp + "_"):
                modo = key.split("_")[1].replace("auto", "AUTO").replace("cool", "COOL").replace("heat", "HEAT").replace("dry", "DRY").replace("fan_only", "FAN")
                fan = key.split("_")[2].replace("auto", "AUTO").replace("low", "LOW").replace("medium", "MED").replace("high", "HIGH")
                print(f"    {temp:>2}° - {modo:>8} - {fan:>4}: {codigo}")
        print()
    
    # Mostrar códigos special
    print("  --- Comandos Especiales ---")
    for key, codigo in IR_CODES.items():
        if key.endswith("_off"):
            print(f"    {'OFF':>6}: {codigo}")
    
    print("=" * 60)


def configuracion_rapida() -> None:
    """Configuración rápida con parámetros predefinidos."""
    print("\n" + "=" * 60)
    print("   CONFIGURACIÓN RÁPIDA")
    print("=" * 60)
    
    opciones_modo = {
        "1": "auto",
        "2": "cool",
        "3": "heat",
        "4": "dry",
        "5": "fan_only",
        "6": "off"
    }
    
    opciones_velocidad = {
        "1": "auto",
        "2": "low",
        "3": "medium",
        "4": "high"
    }
    
    print("Modos disponibles:")
    for key, value in opciones_modo.items():
        print(f"  {key}. {value.upper()}")
    
    print("\nVelocidades del ventilador:")
    for key, value in opciones_velocidad.items():
        print(f"  {key}. {value.upper()}")
    
    print("\nTemperaturas disponibles: 17-30°C")
    
    try:
        choix_mod = input("\nSeleccione modo (1-6): ").strip()
        choix_vit = input("Seleccione velocidad (1-4): ").strip()
        choix_temp = input("Seleccione temperatura (17-30): ").strip()
        
        if choix_mod not in opciones_modo:
            print("Modo no válido")
            return
        if choix_vit not in opciones_velocidad:
            print("Velocidad no válida")
            return
        if not choix_temp.isdigit() or int(choix_temp) < 17 or int(choix_temp) > 30:
            print("Temperatura no válida (debe ser 17-30)")
            return
        
        modo = opciones_modo[choix_mod]
        velocidad = opciones_velocidad[choix_vit]
        temperatura = int(choix_temp)
        
        codigo = generar_codigo(temperatura, modo, velocidad)
        if codigo:
            print(f"\nCódigo generado: {codigo}")
            print("Enviando IR...")
            if enviar_ir(codigo):
                print("✓ IR enviado exitosamente")
            else:
                print("✗ Error al enviar IR")
        else:
            print("✗ Código no encontrado en la base de datos")
            
    except KeyboardInterrupt:
        print("\n\nOperación cancelada por el usuario.")


def main() -> None:
    """Función principal del menú."""
    while True:
        mostrar_menu_principal()
        try:
            opcion = input("\nSeleccione una opción (1-5): ").strip()
            
            if opcion == "1":
                # Enviar código IR
                print("\n--- Enviar Código IR ---")
                mostrar_codigos_disponibles()
                
                temp_input = input("Temperatura (17-30): ").strip()
                if not temp_input.isdigit() or int(temp_input) < 17 or int(temp_input) > 30:
                    print("Temperatura inválida")
                    continue
                
                temp = int(temp_input)
                modo_input = input("Modo (auto/cool/heat/dry/fan_only/off): ").strip().lower()
                valid_modes = ["auto", "cool", "heat", "dry", "fan_only", "off"]
                if modo_input not in valid_modes:
                    print("Modo inválido")
                    continue
                
                vel_input = input("Velocidad del ventilador (auto/low/medium/high): ").strip().lower()
                valid_fans = ["auto", "low", "medium", "high"]
                if vel_input not in valid_fans:
                    print("Velocidad inválida")
                    continue
                
                key = f"{temp}_{modo_input}_{vel_input}"
                codigo = generar_codigo(temp, modo_input, vel_input)
                
                if codigo:
                    print(f"Código: {codigo}")
                    print("Enviando...")
                    if enviar_ir(codigo):
                        print("✓ Éxito")
                    else:
                        print("✗ Error (puede que irsend no esté corriendo)")
                else:
                    print("✗ Código no disponible")
                
                input("\nPresione Enter para continuar...")
            
            elif opcion == "2":
                # Transmission continua
                print("\n--- Transmission Continua ---")
                print("Presione Ctrl+C para detener")
                
                temp_input = input("Temperatura (17-30): ").strip()
                if not temp_input.isdigit() or int(temp_input) < 17 or int(temp_input) > 30:
                    print("Temperatura inválida")
                    continue
                temp = int(temp_input)
                
                modo_input = input("Modo (auto/cool/heat/dry/fan_only/off): ").strip().lower()
                valid_modes = ["auto", "cool", "heat", "dry", "fan_only", "off"]
                if modo_input not in valid_modes:
                    print("Modo inválido")
                    continue
                
                vel_input = input("Velocidad del ventilador (auto/low/medium/high): ").strip().lower()
                valid_fans = ["auto", "low", "medium", "high"]
                if vel_input not in valid_fans:
                    print("Velocidad inválida")
                    continue
                
                key = f"{temp}_{modo_input}_{vel_input}"
                codigo = generar_codigo(temp, modo_input, vel_input)
                
                if not codigo:
                    print("✗ Código no disponible")
                    input("Presione Enter para continuar...")
                    continue
                
                print(f"Enviando {codigo} cada {0.5} segundos...")
                print("Ctrl+C para detener\n")
                
                try:
                    while True:
                        enviar_ir(codigo)
                        time.sleep(0.5)
                except KeyboardInterrupt:
                    print("\n\nTransmisión detenida por el usuario")
                
                input("Presione Enter para continuar...")
            
            elif opcion == "3":
                # Ver códigos disponibles
                mostrar_codigos_disponibles()
                input("Presione Enter para continuar...")
            
            elif opcion == "4":
                # Configuración rápida
                configuracion_rapida()
            
            elif opcion == "5":
                # Salir
                print("\nSaliendo... Hasta luego!")
                sys.exit(0)
            
            else:
                print("\nOpción no válida. Por favor seleccione 1-5.")
                input("Presione Enter para continuar...")
        
        except KeyboardInterrupt:
            print("\n\nSaliendo del menú...")
            sys.exit(0)


if __name__ == "__main__":
    main()