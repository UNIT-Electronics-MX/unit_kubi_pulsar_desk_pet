## 5. Ensamble y operación

### 5.1 Ensamble

Imprime las piezas en PLA con relleno de 10 %, respetando la orientación sugerida en los archivos de laminado. Activa soportes solo donde sean estrictamente necesarios y retira con cuidado los salientes pequeños. Prueba el ajuste de todas las piezas antes de realizar cualquier unión permanente.

#### Paso 1. Unir el DisplayHolder al BatteryHolder

Coloca el **DisplayHolder** sobre el **BatteryHolder**. Con el cautín a temperatura media, une ambas piezas fundiendo sus puntos de contacto de forma uniforme.

![Paso 1.1](assets/manual/assembly/Step1-1.png){width=2.6in}
![Paso 1.2](assets/manual/assembly/Step1-2.png){width=1.6in}

#### Paso 2. Soldar la pantalla y el conector PH 2.0

Suelda la **pantalla OLED** directamente al **expansor I2C con bus QWIIC**. Después suelda el **conector PH de 2 pines** a la tarjeta **Pulsar**.

![Paso 2.1](assets/manual/assembly/Step2-1.png){width=1.5in}
![Paso 2.2](assets/manual/assembly/Step2-2.png){width=0.8in}
![Paso 2.3](assets/manual/assembly/Step2-3.png){width=1.8in}
![Paso 2.4](assets/manual/assembly/Step2-4.png){width=1.6in}

#### Paso 3. Colocar y fijar la pantalla en el DisplayHolder

Inserta la pantalla, ya soldada al expansor, en el **DisplayHolder** desde la parte posterior, alineando sus dos orificios de montaje con los del soporte. Fíjala con **dos tornillos M1.2x4** (KUB14), uno en cada orificio.

Este paso ya no requiere fundir el plástico con el cautín: la pantalla queda sujeta únicamente con tornillos.

> **Nota:** aprieta los tornillos solo hasta que la pantalla quede firme. Un apriete excesivo puede agrietar el soporte o dañar la tarjeta de la pantalla.

![Paso 3.1: pantalla alineada y tornillos listos](assets/manual/assembly/Step3-1.png){width=2.6in}
![Paso 3.2: pantalla fijada con los dos tornillos M1.2x4](assets/manual/assembly/Step3-2.png){width=2.6in}

#### Paso 4. Colocar el BMI270 en el SensorHolder

Coloca el **BMI270** en la posición correcta del **SensorHolder**, respetando su orientación, y fíjalo con **dos tornillos M2x5** (KUB15).

![Paso 4.1](assets/manual/assembly/Step4-1.png){width=1.4in}
![Paso 4.2](assets/manual/assembly/Step4-2.png){width=2.4in}

#### Paso 5. Unir el SensorHolder al BatteryHolder

Acopla el **SensorHolder** al **BatteryHolder** y une ambas piezas con el cautín.

![Paso 5.1](assets/manual/assembly/Step5-1.png){width=2.0in}
![Paso 5.2](assets/manual/assembly/Step5-2.png){width=2.6in}

#### Paso 6. Insertar la batería LiPo

Coloca la batería LiPo de 3.7 V y 400 mAh en el **BatteryHolder**.

![Paso 6](assets/manual/assembly/Step6.png){width=2.8in}

#### Paso 7. Fijar la Pulsar al BatteryHolder

Fija la **Pulsar** al **BatteryHolder** con **dos tornillos M2x5** (KUB15). Conecta la batería a la Pulsar y asegúrala al BatteryHolder. Conecta todos los cables QWIIC entre la pantalla, el sensor y la Pulsar.

![Paso 7.1](assets/manual/assembly/Step7-1.png){width=3.4in}
![Paso 7.2](assets/manual/assembly/Step7-2.png){width=2.6in}

#### Paso 8. Colocar el conjunto electrónico en el Front

Introduce el conjunto electrónico completo en la carcasa **Front**.

![Paso 8.1](assets/manual/assembly/Step8-1.png){width=3.4in}
![Paso 8.2](assets/manual/assembly/Step8-2.png){width=2.0in}

#### Paso 9. Colocar las MergePiece

Inserta las dos **MergePiece** en los costados del **Front** para asegurar la estructura.

![Paso 9.1](assets/manual/assembly/Step9-1.png){width=3.0in}
![Paso 9.2](assets/manual/assembly/Step9-2.png){width=2.0in}

#### Paso 10. Colocar la tapa Back

Cierra a Kubi colocando la tapa **Back** sobre el conjunto. Verifica que ningún cable quede pellizcado.

![Paso 10.1](assets/manual/assembly/Step10-1.png){width=2.6in}
![Paso 10.2](assets/manual/assembly/Step10-2.png){width=1.6in}

![Kubi ensamblado, vista posterior](assets/manual/kubi-back.png){width=2.8in}

### 5.2 Puesta en marcha

Tiempo estimado de puesta en funcionamiento: 30 minutos.

1. Carga completamente la batería conectando la Pulsar a un puerto USB con un cable USB-C de buena calidad.
2. Enciende a Kubi y verifica que la pantalla muestre la animación inicial.
3. Si la pantalla permanece apagada, abre la carcasa y revisa la batería, el conector PH 2.0 y los cables QWIIC.

### 5.3 Carga de firmware

Kubi usa la biblioteca **Devlab_BL** para Arduino, que incluye el control de la pantalla, la lectura del BMI270, las animaciones, los modos automáticos y el manejo de comandos Web Bluetooth.

1. Abre el Arduino IDE y selecciona **Sketch → Include Library → Manage Libraries**.
2. Busca `Devlab_BL` e instálala.
3. Habilita **USB CDC On Boot** en el menú de herramientas antes de cargar el programa a la Pulsar ESP32-H2, para ver mensajes de depuración en el Monitor Serie.
4. Selecciona la tarjeta y el puerto, abre un ejemplo de la biblioteca y cárgalo.
5. Abre el Monitor Serie para verificar los mensajes de arranque, la lectura del sensor y el estado del Bluetooth.

El firmware de referencia del repositorio se encuentra en `software/kubi` (ESP32-H2) y `software/kubi_c6` (ESP32-C6).

### 5.4 Control desde el navegador (Web Bluetooth)

Con Google Chrome abre el controlador web de Kubi:

https://unit-electronics-mx.github.io/unit_devlab_bl_library/

Desde ahí puedes conectarte a Kubi por Bluetooth, mostrar mensajes, activar emociones, consultar el clima, usar el temporizador Pomodoro y mostrar la hora.

### 5.5 Emociones y modo automático

Las emociones disponibles son feliz, somnoliento, sorprendido, guiño, enojado y vómito. En **modo automático** el firmware usa el acelerómetro del BMI270 para activar reacciones y animaciones al mover o inclinar a Kubi.

### 5.6 Mensajes, clima, Pomodoro y hora

| Función | Descripción |
|---|---|
| Mensajes | Texto personalizado enviado desde el controlador y mostrado en la pantalla. |
| Clima | El controlador obtiene la temperatura de un servicio en línea y la envía a Kubi. |
| Pomodoro | Cuenta regresiva de trabajo y descanso con indicación visual en la pantalla. |
| Hora | Muestra la hora sincronizada desde un dispositivo conectado o desde un RTC, según el firmware. |
