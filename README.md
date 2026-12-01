# PioPio - Guía de Observación de Aves

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.9%2B-02569B?style=flat-square&logo=flutter)
![Dart](https://img.shields.io/badge/Dart-Language-0175C2?style=flat-square&logo=dart)
![Firebase](https://img.shields.io/badge/Firebase-Integration-FFCA28?style=flat-square&logo=firebase)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)
![Status](https://img.shields.io/badge/Status-In%20Development-yellow?style=flat-square)

**Una aplicación móvil para observadores de aves que permite registrar avistamientos, gestionar guías personalizadas y compartir experiencias**

[Características](#-características) • [Tecnología](#-tecnología) • [Instalación](#-instalación) • [Estructura](#-estructura-del-proyecto) • [Equipo](#-equipo)

</div>

---

## Resumen

**PioPio** es una aplicación móvil multiplataforma desarrollada con **Flutter** que facilita la observación y documentación de aves en su entorno natural. 

### ¿Por qué PioPio?
- **Registro centralizado**: Documenta tus avistamientos con fotos, ubicación y notas
- **Sincronización en la nube**: Almacena tu base de datos en Firebase
- **Localización GPS**: Registra automáticamente dónde viste cada ave
- **Grabación de audio**: Captura los sonidos de las aves observadas
- **Autenticación segura**: Acceso personalizado mediante Google Sign-In

### Métricas Clave
- **Plataformas soportadas**: iOS, Android, Web
- **Base de datos**: Firebase (Firestore + Storage)
- **Estado actual**: En desarrollo activo

---

## Características

### Core
| Característica | Descripción | Estado |
|---|---|---|
| **Autenticación** | Google Sign-In integrado con Firebase Auth | ✅ Implementado |
| **Registro de avistamientos** | Captura fotos, ubicación y datos de observaciones | ✅ Implementado |
| **Almacenamiento en nube** | Sincronización automática en Firebase | ✅ Implementado |
| **Mapas integrados** | Visualización de avistamientos por ubicación | En desarrollo |
| **Guías de aves** | Catálogo organizado de especies |  En desarrollo |
| **Grabación de audio** | Captura de sonidos característicos | ✅ Implementado |

### Interfaz de Usuario
- Diseño Material Design 3
- Interfaz responsiva para múltiples tamaños
- Soporte para modo claro/oscuro
- Animaciones y transiciones fluidas

---

## Tecnología

### Stack Principal
```
Flutter (3.9+) 
├── Dart 
├── Firebase (Auth, Firestore, Storage)
├── Provider (State Management)
└── Material Design 3
```

### Dependencias Clave
| Dependencia | Propósito | Versión |
|---|---|---|
| **firebase_core** | Inicialización de Firebase | 4.2.1 |
| **firebase_auth** | Autenticación de usuarios | 6.1.2 |
| **firebase_storage** | Almacenamiento de archivos | 13.0.4 |
| **google_sign_in** | Integración con Google | 7.2.0 |
| **location** | Servicios de GPS | 8.0.1 |
| **record** | Grabación de audio | 6.1.2 |
| **dio** | Cliente HTTP | 5.9.0 |

---

## Instalación

### Requisitos Previos
- **Flutter**: 3.9.0 o superior
- **Dart**: 3.9.0 o superior
- **Git**: Para clonar el repositorio
- **Firebase**: Proyecto activo con credenciales configuradas

### Pasos de Instalación

1. **Clonar el repositorio**
```bash
git clone https://github.com/BrendanRubilar/PioPio.git
cd PioPio/piopio
```

2. **Instalar dependencias**
```bash
flutter pub get
```

3. **Configurar Firebase**
```bash
# Genera configuración de Google Services
flutterfire configure --project=tu-proyecto-firebase
```

4. **Ejecutar la aplicación**

**En Android:**
```bash
flutter run -d android
```

**En iOS:**
```bash
flutter run -d ios
```

**En Web:**
```bash
flutter run -d web
```

---

## Estructura del Proyecto

```
PioPio-Project/
├── piopio/                    # Aplicación Flutter principal
│   ├── lib/
│   │   ├── main.dart         # Punto de entrada
│   │   ├── screens/          # Pantallas de la aplicación
│   │   │   ├── PiopioScreen.dart
│   │   │   ├── login_screen.dart
│   │   │   ├── home_screen.dart
│   │   │   └── config_screen.dart
│   │   ├── models/           # Modelos de datos
│   │   ├── services/         # Servicios (Firebase, API)
│   │   ├── widgets/          # Componentes reutilizables
│   │   ├── templates/        # Plantillas de UI
│   │   ├── Birds/            # Datos de especies de aves
│   │   └── firebase_options.dart
│   ├── assets/               # Recursos (imágenes, iconos)
│   ├── pubspec.yaml          # Dependencias del proyecto
│   ├── android/              # Configuración específica Android
│   ├── ios/                  # Configuración específica iOS
│   └── web/                  # Configuración específica Web
└── README.md
```

### Descripción de Directorios

| Directorio | Propósito |
|---|---|
| **screens/** | Pantallas principales de la aplicación (autenticación, inicio, configuración) |
| **models/** | Clases y estructuras de datos (Usuario, Avistamiento, Ave) |
| **services/** | Servicios de integración (Firebase, API externa, localización) |
| **widgets/** | Componentes UI reutilizables |
| **templates/** | Plantillas predefinidas de layouts |
| **Birds/** | Base de datos local de especies de aves |

---

## 🔧 Configuración

### Variables de Entorno
Crea un archivo `.env` en la raíz de `piopio/`:

```
FIREBASE_PROJECT_ID=tu-proyecto-id
FIREBASE_API_KEY=tu-api-key
```

### Configuración de Firebase
1. Accede a [Firebase Console](https://console.firebase.google.com)
2. Crea un nuevo proyecto o usa uno existente
3. Descarga las credenciales (`google-services.json` para Android, `GoogleService-Info.plist` para iOS)
4. Ejecuta `flutterfire configure`

---

## Decisiones Técnicas

### ¿Por qué Flutter?
- **Multiplataforma**: Una única base de código para iOS, Android y Web
- **Performance**: Compilación nativa a código máquina
- **Comunidad activa**: Amplio ecosistema de paquetes

### ¿Por qué Firebase?
- **Sin servidor**: Gestión automática de infraestructura
- **Tiempo real**: Sincronización instantánea de datos
- **Seguridad**: Autenticación integrada y reglas de seguridad

### ¿Por qué Dart?
- **Tipado fuerte**: Mayor seguridad y mantenibilidad del código
- **AOT Compilation**: Mejor performance en dispositivos móviles
- **Sintaxis familiar**: Similar a Java, Kotlin y C#

---

## Seguridad

### Prácticas Implementadas
- ✅ Autenticación con Google Sign-In
- ✅ Tokens JWT seguros en Firebase Auth
- ✅ Reglas de seguridad en Firestore
- ✅ Encriptación en tránsito (HTTPS)
- ✅ Validación de entrada en cliente

### ⚠️ Consideraciones
```
// Nunca commits credenciales
firebase_options.dart → incluido en .gitignore
google-services.json → no versionado
```

---

## Límites y Futuro

### Limitaciones Actuales
- 🔄 Mapas aún en desarrollo
- 📸 Límite de 50MB por usuario en Storage
- 🌐 Web version limitada en funcionalidad de GPS
- 📱 iOS requiere permisos manuals en Info.plist

### Roadmap Futuro
- [ ] Integración con APIs de ornitología (eBird)
- [ ] Galería de fotos con reconocimiento de IA
- [ ] Comunidad de observadores
- [ ] Estadísticas y análisis de avistamientos
- [ ] Sincronización offline
- [ ] Notificaciones de migraciones

---

## Cómo Ejecutar

### Desarrollo Local
```bash
# Terminal 1: Monitorear cambios
flutter run --verbose

# Terminal 2: (Opcional) Hot reload
r  # Hot reload
R  # Hot restart
q  # Quit
```

### Testing
```bash
# Tests unitarios
flutter test

# Coverage
flutter test --coverage
```

### Build para Producción
```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web --release
```

---

## Recursos y Referencias

- [Documentación de Flutter](https://flutter.dev/docs)
- [Firebase para Flutter](https://firebase.google.com/docs/flutter/setup)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Material Design 3](https://m3.material.io/)

---

## Equipo y Agradecimientos

### Contribuidores
- **Brendan Rubilar** 
- **Tomas Cid**
- **Tomás Contreras**
- **Leonardo Lovera**
- **Alberto Ferrada**
- **Raul Zapata**
- **Claudia Cser**

### Comunidad
Agradecemos a la comunidad de Flutter y a los observadores de aves que contribuyen con datos y retroalimentación.

---

## 📄 Licencia

Este proyecto está bajo la licencia **MIT** - ver el archivo [LICENSE](LICENSE) para más detalles.

```
MIT License

Copyright (c) 2024 Brendan Rubilar

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software...
```

---

<div align="center">

</div>
