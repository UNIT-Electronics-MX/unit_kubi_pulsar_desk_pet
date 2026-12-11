## 4. Conectores y conexiones

### Objetivo

Interconectar la tarjeta Pulsar con la pantalla OLED, el sensor BMI270 y la batería mediante el bus I2C (QWIIC) y el conector PH 2.0.

### 4.1 Resumen de conexiones

| Módulo | Conectado a | Cable / conector |
|---|---|---|
| Pantalla OLED 128×64 | UNIT Expansor I2C con bus QWIIC | Soldada directamente al expansor |
| UNIT Expansor I2C con bus QWIIC | Pulsar | Cable QWIIC |
| BMI270 | Pulsar (bus I2C) | Cable QWIIC |
| Batería LiPo 3.7 V | Pulsar | Conector PH 2.0 mm de 2 pines |
| Pulsar | Computadora / cargador | Cable USB-C |

### 4.2 Bus I2C

El firmware de referencia inicializa el bus I2C con los pines siguientes:

| Tarjeta | SDA | SCL |
|---|---|---|
| Pulsar ESP32-C6 (`software/kubi_c6`) | GPIO 6 | GPIO 7 |
| Pulsar ESP32-H2 (`software/kubi`) | GPIO 12 | GPIO 22 |

| Dispositivo | Dirección I2C |
|---|---|
| Pantalla OLED SSD1306 | 0x3C |
| BMI270 | 0x69 |


### 4.3 Conexión de la batería y los cables QWIIC

1. Suelda el conector PH 2.0 mm de 2 pines a la tarjeta Pulsar y conecta la batería. Verifica la polaridad antes de conectar.
2. Conecta los cables QWIIC entre la Pulsar, el expansor I2C y el BMI270. Los conectores QWIIC solo entran en una posición; no los fuerces.
3. Conecta todos los cables **antes** de colocar la tapa Back: una vez cerrada la carcasa no es posible acceder a ellos.

![Vista posterior con la tarjeta Pulsar instalada](assets/manual/kubi-electronics.png){width=3.2in}
