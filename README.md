# Ejemplo de Rendimiento y Redes en Flutter 🚀

Este proyecto es una demostración práctica de técnicas de optimización de rendimiento en Flutter e integración de redes. Sirve como un recurso educativo para entender cómo construir aplicaciones Flutter eficientes e interactuar con APIs REST.

## ✨ Características

La aplicación se divide en tres secciones principales:

### 1. Bajo Rendimiento (Low Performance) 🫣❌
- Demuestra errores comunes que conducen a bloqueos de UI (jank) y alto uso de recursos.
- Simula reconstrucciones pesadas de widgets y renderizado de listas no optimizado.
- Útil para entender qué *no* hacer en el desarrollo con Flutter.

### 2. Alto Rendimiento (High Performance) 📈✅
- Muestra la versión optimizada de la misma interfaz de usuario.
- Implementa mejores prácticas para renderizar listas y árboles de widgets complejos.
- Demuestra desplazamiento fluido y gestión eficiente de recursos.

### 3. Ejemplo de Red (Network Example) 🌐
- Un ejemplo práctico de obtención de datos desde la [PokeAPI](https://pokeapi.co/).
- Utiliza el paquete `http` para realizar peticiones de red.
- Implementa el patrón `Provider` para la gestión de estado y la separación de la lógica de negocio de la UI.

## 🛠️ Comenzando

Sigue estos pasos para ejecutar el proyecto localmente.

### Prerrequisitos
- [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado en tu máquina.
- Un IDE (VS Code o Android Studio) con los plugins de Flutter configurados.

### Instalación

1. **Clona el repositorio:**
   ```bash
   git clone https://github.com/richardmijo/flutter_performace.git
   cd flutter_performace
   ```

2. **Instala las dependencias:**
   ```bash
   flutter pub get
   ```

3. **Ejecuta la aplicación:**
   Selecciona tu dispositivo objetivo (emulador o dispositivo físico) y ejecuta:
   ```bash
   flutter run
   ```

## 📂 Estructura del Proyecto

- `lib/pages/`: Contiene la lógica de UI de las pantallas (Home, LowPerfo, HighPerfo, Network).
- `lib/config/`: Archivos de configuración, rutas y providers.
- `lib/pokemon/`: Dominio, infraestructura y casos de uso para la funcionalidad de Pokemon.

## 🤝 Contribuir

¡Siéntete libre de hacer un fork de este repositorio y enviar pull requests si tienes mejoras o ejemplos adicionales de rendimiento!
