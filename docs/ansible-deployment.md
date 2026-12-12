# iot_ac - Ansible Deployment

## Role Structure: `ansible/roles/iot_ac/`

### Tasks Overview
- `tasks/main.yml` - Orchestrates all sub-tasks
- `tasks/lirc.yml` - LIRC installation and configuration
- `tasks/htu21d.yml` - HTU21D sensor setup
- `tasks/iot.yml` - User creation, service setup, configuration

### Default Variables: `defaults/main.yml`
- `iot_ac_mqtt_port`: 1883
- `iot_ac_mqtt_user`: iot_ac
- `iot_ac_user`: iot_ac
- `iot_ac_config`: MQTT connection settings

### LIRC Configuration
- Installs patched LIRC .deb packages from `lirc/` directory
- Copies `lircd.conf` with Midea AC remote codes
- Configures `lirc_options.conf` for daemon settings
- Modifies systemd service for unprivileged user

### Sensor Setup (htu21d.yml)
- Installs i2c-tools, python3-dev, wiringpi
- Configures dtparam in `/boot/config.txt`
- Enables i2c kernel module
- Reboots Raspberry Pi for changes

### Service Installation (iot.yml)
- Creates system user `iot_ac`
- Copies `iot_ac.service.j2` template to `/etc/systemd/system/`
- Copies requirements.txt and iot_ac.py to `/usr/local/lib/iot_ac_service/`
- Creates config.json from Ansible vars
- Enables and starts systemd service

### Template: `iot_ac.service.j2`
- Unit: Description, After=network-online.target, Requires=lircd.service
- Service: ExecStart python3, User=iot_ac, Restart=on-failure
- Install: WantedBy=default.target