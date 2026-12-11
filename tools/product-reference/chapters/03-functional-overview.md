## 3. Descripción funcional

| Subsistema | Componentes | Función en Kubi |
|---|---|---|
| Control y comunicación | UNIT Pulsar ESP32-C6 / ESP32-H2 | Ejecuta el firmware, gestiona el Bluetooth y coordina la pantalla y el sensor. |
| Visualización | Pantalla OLED 128×64 (SSD1306, dirección I2C 0x3C) | Muestra emociones, mensajes, hora, clima y temporizador. |
| Percepción de movimiento | BMI270 (dirección I2C 0x69) | Detecta movimiento y orientación para activar reacciones automáticas. |
| Interconexión | UNIT Expansor I2C con bus QWIIC y cables QWIIC | Distribuye el bus I2C entre la Pulsar, la pantalla y el sensor. |
| Alimentación | Batería LiPo 3.7 V 400 mAh | Permite la operación portátil sin cable. |
| Estructura | Front, Back, BatteryHolder, DisplayHolder, SensorHolder y 2 MergePiece | Alojan, alinean y protegen la electrónica. |
| Control remoto | Web Bluetooth Controller (navegador Google Chrome) | Envía comandos a Kubi: emociones, mensajes, clima, hora y Pomodoro. |

![Conjunto electrónico montado sobre los soportes](assets/manual/kubi-electronics.png){width=3.4in}

Con el modo automático activo, el firmware usa los datos del BMI270 para disparar reacciones y animaciones. Las emociones disponibles son: feliz, somnoliento, sorprendido, guiño, enojado y vómito. Las funciones disponibles dependen del firmware cargado en la Pulsar.
