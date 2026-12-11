## Descripción

Kubi es una mascota de escritorio modular de UNIT Electronics. Combina una pantalla OLED que muestra emociones animadas, un sensor de movimiento BMI270, una batería LiPo y comunicación inalámbrica, todo controlado por una tarjeta UNIT Pulsar ESP32. Está pensada para makers, estudiantes, docentes y desarrolladores de sistemas embebidos.

![Kubi Desk Pet ensamblado](assets/manual/kubi-hero.png){width=3.4in}

### Aplicaciones

Durante el proyecto ensamblarás impresiones 3D con electrónica modular conectada por QWIIC y fijarás las tarjetas con tornillería métrica. Después podrás programar a Kubi para que reaccione al movimiento, muestre mensajes, hora, clima o un temporizador Pomodoro, y controlarlo desde el navegador con Web Bluetooth.

### Características del hardware

- Expresiones emocionales animadas en pantalla OLED.
- Detección de movimiento y orientación con el sensor BMI270.
- Conectividad modular QWIIC / DevLab.
- Comunicación inalámbrica con la tarjeta Pulsar ESP32-C6 o ESP32-H2.
- Operación portátil con batería LiPo recargable por USB-C.
- Arquitectura expandible hacia otros módulos del ecosistema DevLab.

La tarjeta UNIT Pulsar es compatible con los siguientes entornos de programación:

Arduino IDE  
MicroPython  
ESP-IDF  
PlatformIO

#### Materiales

PLA (piezas impresas en 3D)  

#### Electrónica

Tarjeta UNIT Pulsar ESP32-C6 / ESP32-H2  
Pantalla OLED 128×64 de 0.96" I2C (SSD1306)  
UNIT Expansor I2C con bus QWIIC  
Sensor inercial BMI270 (DevLab)  
Batería LiPo 3.7 V 400 mAh  
Cables QWIIC  
Conector PH 2.0 mm de 2 pines

#### Tornillería

Tornillos M1.2x4 (2 piezas): fijan la pantalla al DisplayHolder  
Tornillos M2x5 (4 piezas): fijan el BMI270 y la tarjeta Pulsar

#### Herramientas recomendadas para el ensamble (no incluidas)

Cautín  
Desarmador de precisión Phillips  
Pinzas de punta delgada  
Impresora 3D (si imprimes tus propias piezas)

Nota: el firmware y las conexiones que se muestran en este manual son una configuración de referencia. Puedes desarrollar tu propio código, verificando siempre la polaridad y los niveles de voltaje de cada módulo antes de energizar.
