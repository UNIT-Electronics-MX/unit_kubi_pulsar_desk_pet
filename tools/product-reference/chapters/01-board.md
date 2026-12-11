## 1. El kit

### 1.1 Lista de materiales

| Folio | Descripción | Imagen | Cantidad |
|---|---|---|---:|
| KUB01 | Front (carcasa frontal, impresión 3D) | ![KUB01: Front](assets/manual/bom/front.png){width=0.8in} | 1 |
| KUB02 | Back (tapa trasera, impresión 3D) | ![KUB02: Back](assets/manual/bom/back.png){width=0.8in} | 1 |
| KUB03 | BatteryHolder (impresión 3D) | ![KUB03: BatteryHolder](assets/manual/bom/batteryholder.png){width=0.8in} | 1 |
| KUB04 | DisplayHolder (impresión 3D) | ![KUB04: DisplayHolder](assets/manual/bom/displayholder.png){width=0.8in} | 1 |
| KUB05 | SensorHolder (impresión 3D) | ![KUB05: SensorHolder](assets/manual/bom/sensorholder.png){width=0.8in} | 1 |
| KUB06 | MergePiece (impresión 3D) | ![KUB06: MergePiece](assets/manual/bom/mergepiece.png){width=0.8in} | 2 |
| KUB07 | UNIT Pulsar ESP32-C6 / ESP32-H2 | ![KUB07: UNIT Pulsar](assets/manual/bom/pulsar.png){width=0.5in} | 1 |
| KUB08 | Pantalla OLED 128×64 0.96" I2C (SSD1306) | ![KUB08: Pantalla OLED](assets/manual/bom/oled.png){width=0.8in} | 1 |
| KUB09 | UNIT Expansor I2C con bus QWIIC | ![KUB09: Expansor I2C](assets/manual/bom/qwiic.png){width=0.8in} | 1 |
| KUB10 | Sensor inercial BMI270 (DevLab) | ![KUB10: BMI270](assets/manual/bom/bmi270.png){width=0.8in} | 1 |
| KUB11 | Batería LiPo 3.7 V 400 mAh | ![KUB11: Batería LiPo](assets/manual/bom/battery.png){width=0.8in} | 1 |
| KUB12 | Cable QWIIC | — | 2 |
| KUB13 | Conector PH 2.0 mm de 2 pines (batería y Pulsar) | — | 1 |
| KUB14 | Tornillo M1.2x4 (pantalla – DisplayHolder) | ![KUB14: Tornillo M1.2x4](assets/manual/bom/screw-m12x4.png){width=0.6in} | 2 |
| KUB15 | Tornillo M2x5 (BMI270 y Pulsar) | ![KUB15: Tornillo M2x5](assets/manual/bom/screw-m2x5.png){width=0.6in} | 4 |

![Piezas del kit en vista explosionada](assets/manual/kubi-exploded.png){width=5.6in}

Las piezas KUB01 a KUB06 se imprimen a partir de los archivos STL de la carpeta `hardware/mechanics` del repositorio. El grupo **KubiBasic** (BatteryHolder, DisplayHolder y SensorHolder) corresponde a esta versión; las carpetas KubiBuzzer y KubiRTC contienen variantes con módulos adicionales y usan el mismo DisplayHolder.
