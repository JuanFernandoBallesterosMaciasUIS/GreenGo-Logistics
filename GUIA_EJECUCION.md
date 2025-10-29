# 🚀 Guía de Ejecución - GreenGo Logistics

## Requisitos Previos

Asegúrate de tener instalado:
- **Flutter 3.0+** ([Descargar](https://flutter.dev/docs/get-started/install))
- **Dart SDK** (incluido con Flutter)
- **Android Studio** o **Xcode** (para emulador)
- **Un emulador o dispositivo físico**

## Verificar Instalación

```powershell
flutter --version
dart --version
flutter doctor
```

## Pasos de Ejecución (Windows)

### 1. Abrir PowerShell en la carpeta del proyecto

```powershell
cd "c:\Users\jball\OneDrive\Documentos\UIS\septimo semestre\flutter\GreenGo-Logistics"
```

### 2. Obtener dependencias

```powershell
flutter pub get
```

### 3. Listar dispositivos disponibles

```powershell
flutter devices
```

### 4. Ejecutar la aplicación

**En emulador Android:**
```powershell
flutter run
```

**En un dispositivo físico específico:**
```powershell
flutter run -d <device_id>
```

### 5. (Opcional) Ejecutar en modo release

```powershell
flutter run --release
```

---

## Pasos de Ejecución (macOS)

### 1. Navegar a la carpeta

```bash
cd path/to/GreenGo-Logistics
```

### 2. Obtener dependencias

```bash
flutter pub get
```

### 3. Ejecutar

```bash
flutter run
```

---

## Pasos de Ejecución (Linux)

```bash
cd path/to/GreenGo-Logistics
flutter pub get
flutter run
```

---

## Solución de Problemas Comunes

### ❌ "flutter command not found"
**Solución:** Agrega Flutter al PATH
```powershell
# En Windows, edita tus variables de entorno y agrega:
C:\path\to\flutter\bin
```

### ❌ "No devices found"
**Solución:** Inicia un emulador o conecta un dispositivo físico
```powershell
flutter emulators --launch Pixel_4_API_30
```

### ❌ Error de dependencias
**Solución:** Limpia y reinstala
```powershell
flutter clean
flutter pub get
```

### ❌ Problemas de construcción
**Solución:** Ejecuta doctor para diagnosticar
```powershell
flutter doctor -v
```

---

## Características que Verás

### 🎯 Pantalla de Repartidor
1. Lista de entregas pendientes
2. Botón "Marcar Completada" en cada entrega
3. Indicador de urgencia (naranja)
4. Información de cliente, dirección y horario

### 📊 Pantalla de Supervisor
1. Estadísticas en tiempo real
2. Barra de progreso animada
3. Filtros por estado
4. Vista completa de todas las entregas

### ✨ Interactividad
- Haz clic en "Marcar Completada" → Se actualiza automáticamente
- Los cambios se reflejan en ambas vistas
- Notificaciones de confirmación
- Botón de reset en la barra superior

---

## Compilación para Producción

### Build APK (Android)
```powershell
flutter build apk
# El archivo estará en: build\app\outputs\flutter-apk\app-release.apk
```

### Build iOS
```powershell
flutter build ios
```

### Build Web
```powershell
flutter build web
# Sirve el contenido de: build\web
```

---

## Estructura del Proyecto

```
GreenGo-Logistics/
├── lib/
│   ├── main.dart
│   ├── theme/
│   │   └── app_theme.dart
│   ├── models/
│   │   └── delivery_model.dart
│   ├── providers/
│   │   └── delivery_provider.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── delivery_driver_screen.dart
│   │   └── supervisor_screen.dart
│   └── widgets/
│       ├── delivery_card.dart
│       ├── animated_progress_bar.dart
│       └── stat_card.dart
├── pubspec.yaml
├── README_APP.md
└── ANALISIS_PROYECTO.md
```

---

## Atajos Útiles en Flutter

### Durante el desarrollo
```
r       → Recarga caliente (hot reload)
R       → Restart completo
h       → Muestra opciones de ayuda
d       → Desconecta del dispositivo
q       → Sale del modo debug
```

### Comandos útiles
```powershell
flutter logs              # Ver logs en tiempo real
flutter analyze           # Análisis de código
flutter format lib/       # Formatea el código
flutter test              # Ejecuta pruebas
```

---

## Consejos de Desarrollo

1. **Hot Reload**: Presiona `r` para ver cambios instantáneamente
2. **Debugging**: Usa `debugPrint()` para logs
3. **DevTools**: Accede con `flutter run` y busca devtools en los logs

---

## 🎉 ¡Listo!

La aplicación debería ejecutarse sin problemas. Si encuentras algún problema:

1. Ejecuta `flutter doctor -v`
2. Revisa los logs con `flutter logs`
3. Intenta `flutter clean` y `flutter pub get` nuevamente

---

## 📞 Ayuda Adicional

- [Documentación de Flutter](https://flutter.dev/docs)
- [Stack Overflow - Flutter Tag](https://stackoverflow.com/questions/tagged/flutter)
- [Flutter Community](https://flutter.dev/community)

**¡Disfruta usando GreenGo Logistics! 🚀📦🚴**
