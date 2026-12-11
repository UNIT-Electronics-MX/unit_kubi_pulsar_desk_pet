# Hardware

<div align="center">
<a href="#"><img src="resources/Schematics_icon.jpg?raw=false" width="500px"><br/>Schematics</a>
</div>


# Materials and Tools

| Material / Tool | Description |
|---|---|
| Pulsar H2/C6 | Main microcontroller platform used for wireless communication and processing |
| 3D Printer | Used to manufacture the enclosure and mechanical components |
| Soldering Kit | Required for electronic assembly and prototyping |
| QWIIC Connectors | Standardized modular connection system |
| DevLab BMI270 Sensor | Motion and orientation sensor |
| DevLab QWIIC Expander | Multi-device expansion interface |
| OLED SSD1306 Display | Display used for emotions and animations |
| LiPo Battery 3.7V | Portable rechargeable power source |
| M1.2x4 screws (x2) | Fasten the OLED display to the DisplayHolder |
| M2x5 screws (x4) | Fasten the BMI270 (x2) and the Pulsar (x2) |
| Phillips precision screwdriver | Tighten the M1.2x4 and M2x5 screws |


# Mechanics

STL files are in [`mechanics`](mechanics): `MainBody` (Front, Back, MergePiece) plus one folder per variant (`KubiBasic`, `KubiBuzzer`, `KubiRTC`) with its BatteryHolder, DisplayHolder and SensorHolder. Overall dimensions of the assembled Kubi: 70.9 x 56.5 x 70.0 mm.

> **DisplayHolder update:** the display is secured with two M1.2x4 screws; it no longer relies on melted printed pins. All variants (`KubiBasic`, `KubiBuzzer`, `KubiRTC`) use the same screw-mounted `DisplayHolder.stl`.

# Software Support

| Environment | Support |
|---|---|
| Arduino IDE | Supported |
| MicroPython | Supported |
| ESP-IDF | Supported |
| PlatformIO | Supported |


# Applications

Kubi can be used in several scenarios including:

- Embedded systems education
- Human-machine interaction experiments
- IoT demonstrations
- Interactive robotics projects
- Emotional UI prototyping
- Smart desktop assistants
- Sensor experimentation platforms
- STEM workshops and events



# Future Development

Planned future features include:

- BLE companion application
- Voice synthesis and sound effects
- AI-generated emotional behaviors
- Touch interaction support
- TinyML integration
- Cloud connectivity
- Multi-device synchronization
- Animated eye rendering engine
