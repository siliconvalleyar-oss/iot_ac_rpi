# iot_ac

**Archivado el 2 de marzo de 2023**

La funcionalidad de este proyecto ha sido reemplazada por un [sensor de temperatura Zigbee](https://sonoff.tech/product/gateway-and-sensors/snzb-02/) y un [control remoto IR TuYa](https://www.aliexpress.com/item/1005004988071727.html) flasheado con ESPHome: [infra/living-room-ac.yaml](https://github.com/andrasmaroy/infra/blob/main/kubernetes/home/apps/home-automation/esphome/devices/living-room-ac.yaml).

Controlar una unidad de aire acondicionado Midea split a través de Home Assistant con un Raspberry Pi.

## Componentes

* Unidad de aire acondicionado Midea con control R51M
* Raspberry Pi con GPIO de 40 pines
* Adaptador WiFi USB para Pis antiguos
* [Anavi Infrared pHAT](https://www.crowdsupply.com/anavi-technology/infrared-phat) con sensor HTU21D
* Home Assistant
* Broker MQTT de elección

Para comenzar, instala el pHAT junto con el sensor en el Pi. Los LEDs IR deben tener línea de visión del unidad split, pero las señales pueden rebotar bastante en las paredes.

## Instalación

### Preparando la tarjeta SD

Inserta la tarjeta SD y encuentra su ID con `diskutil list` luego ejecuta [prepare-sdcard.sh](prepare-sdcard.sh) para instalar Raspbian en ella:

```sh
./prepare-sdcard.sh /dev/disk3
```

### Instalando en el Pi

Diseñado para usarse como un rol de Ansible incluido en un playbook. Para instalar inclúyelo en el `requirements.yml` así:

```yml
collections:
  - name: git@github.com:andrasmaroy/iot_ac.git#/ansible
    type: git
```

Y en el archivo de playbook para los hosts adecuados:

```yml
- hosts: iot_ac
  collections:
    - andrasmaroy.iot_ac
  tasks:
    - import_role:
        name: iot_ac
```

Presentado como una colección para que pueda instalarse directamente desde la carpeta [ansible](ansible) de este repositorio.

#### Configuración

Las siguientes variables de Ansible están disponibles para configuración:

`mqtt_host` (**requerido**): Hostname del host MQTT al que conectar

`mqtt_port` (default: 1883): Puerto para la conexión MQTT

`mqtt_user` (default: iot_ac): Usuario MQTT

`mqtt_password` (**requerido**): Contraseña MQTT

### Home Assistant

La forma en que el código se comunica con Home Assistant asume que [MQTT Discovery](https://www.home-assistant.io/docs/mqtt/discovery/) está habilitado y presenta como dos [sensores](https://www.home-assistant.io/integrations/sensor.mqtt/) y un [climate](https://www.home-assistant.io/integrations/climate/).

## Decodificando el control remoto

Detalles sobre la decodificación de [Gabriel Oliveira](https://github.com/gabaloliveira/lirc-conf-midea-rg70a-bgef.1-2)
<details>
  <summary>Decodificando el control remoto</summary>

## Decodificación

Los controladores normales (TV, reproductores de Blu-ray, etc.) envían una señal para cada tecla pulsada.

Sin embargo, los controles de A/C necesitan mostrar información sobre el estado actual del A/C, que se almacenan en él y pueden cambiarse aunque el A/C esté fuera de alcance. Por lo tanto, el control necesita enviar todos los parámetros (temperatura, modo actual, velocidad de ventilación, etc.) para evitar problemas de sincronización.

El código para Midea AC es (en hexadecimal):

`0x s F s 0 t m m`

El segundo dígito siempre es `F`, el cuarto dígito siempre es `0`. Podrían tener relación con la dirección del ventilador y/o ajustes de energía, ya que no tuve tiempo de descifrarlos aún.


### 1ª y 3ª dígitos (s): Velocidad del ventilador
```
1 E - auto (en modos donde la velocidad del ventilador solo puede ser "auto" - auto, dry)
B 4 - Auto
9 6 - Low
5 A - Med
3 C - High
```

### 5ª y 7ª dígitos (t): Temperatura
```
0 F - 17°C
1 E - 18°C
3 C - 19°C
2 D - 20°C
6 9 - 21°C
7 8 - 22°C
5 A - 23°C
4 B - 24°C
C 3 - 25°C
D 2 - 26°C
9 6 - 27°C
8 7 - 28°C
A 5 - 29°C
B 4 - 30°C
```

### 6ª y 8ª dígitos (m): Modo
```
8 7 - Auto
0 F - Cool
4 B - Dry/Fan (Fan Speed tells them apart)
C 3 - Heat
```

Ejemplos:
```
17°C, cool, low
0x9F6000FF

23°C, heat, auto
0xBF405CA3
</details>

## Agradecimientos

* [Gabriel Oliveira](https://github.com/gabaloliveira/lirc-conf-midea-rg70a-bgef.1-2) y [NikolaV](https://github.com/nikolav88/midea-r51m-ac-remote-lirc-raw) por los configures LIRC de Midea
* [Parche para Lirc para Raspberry Pi](https://github.com/neuralassembly/raspi/blob/master/lirc-gpio-ir-0.10.patch)