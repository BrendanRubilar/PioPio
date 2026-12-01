# PioPio - Guía de Observación de Aves

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.9%2B-02569B?style=flat-square&logo=flutter)
![Dart](https://img.shields.io/badge/Dart-Language-0175C2?style=flat-square&logo=dart)
![Firebase](https://img.shields.io/badge/Firebase-Integration-FFCA28?style=flat-square&logo=firebase)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)
![Status](https://img.shields.io/badge/Status-Finalizado-lightgrey?style=flat-square)
![Proyecto](https://img.shields.io/badge/Proyecto-Acad%C3%A9mico-blueviolet?style=flat-square)

**Aplicación móvil para observadores de aves que permite registrar avistamientos con foto, ubicación y audio**

[Características](#características) • [Tecnología](#tecnología) • [Instalación](#instalación) • [Estructura](#estructura-del-proyecto) • [Equipo](#equipo)

</div>

---

> **Proyecto académico finalizado.** PioPio se desarrolló como proyecto universitario y ya no recibe mantenimiento ni nuevas funcionalidades. El repositorio se conserva tal como quedó al cierre del proyecto, como referencia.

---

## Resumen

**PioPio** es una aplicación móvil multiplataforma desarrollada con **Flutter** que facilita la observación y documentación de aves en su entorno natural.

### ¿Qué hace PioPio?
- **Registro de avistamientos**: documenta cada observación con fotos, ubicación y notas
- **Almacenamiento en la nube**: los datos se guardan en Firebase
- **Localización GPS**: registra automáticamente dónde viste cada ave
- **Grabación de audio**: captura los sonidos de las aves observadas
- **Autenticación**: acceso personalizado mediante Google Sign-In

### Datos del proyecto
- **Plataformas**: Android, iOS, Web
- **Backend**: Firebase (Auth, Firestore, Storage)
- **Estado**: Finalizado (proyecto académico, sin mantenimiento)

---

## Características

### Implementadas
| Característica | Descripción |
|---|---|
| **Autenticación** | Google Sign-In integrado con Firebase Auth |
| **Registro de avistamientos** | Captura de fotos, ubicación y datos de cada observación |
| **Almacenamiento en nube** | Sincronización con Firebase |
| **Grabación de audio** | Captura de sonidos característicos |

### Fuera del alcance final
Estas funcionalidades se planificaron pero no se completaron antes del cierre del proyecto:
- **Mapas integrados** para visualizar avistamientos por ubicación
- **Guías de aves** con un catálogo organizado de especies

### Interfaz de Usuario
- Diseño Material Design 3
- Interfaz responsiva para distintos tamaños de pantalla
- Soporte para modo claro/oscuro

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

> Las versiones corresponden al estado final del proyecto. Al no recibir mantenimiento, puede ser necesario actualizarlas para compilar con versiones recientes de Flutter.

---

## Instalación

### Requisitos Previos
- **Flutter**: 3.9.0 o superior
- **Dart**: 3.9.0 o superior
- **Git**
- **Firebase**: un proyecto propio con credenciales configuradas (las credenciales originales no están incluidas en el repositorio)

### Pasos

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
flutterfire configure --project=tu-proyecto-firebase
```

4. **Ejecutar la aplicación**
```bash
flutter run -d android   # Android
flutter run -d ios       # iOS
flutter run -d chrome    # Web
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
│   ├── android/              # Configuración Android
│   ├── ios/                  # Configuración iOS
│   └── web/                  # Configuración Web
└── README.md
```

| Directorio | Propósito |
|---|---|
| **screens/** | Pantallas principales (autenticación, inicio, configuración) |
| **models/** | Clases y estructuras de datos (Usuario, Avistamiento, Ave) |
| **services/** | Integración con Firebase, APIs externas y localización |
| **widgets/** | Componentes UI reutilizables |
| **templates/** | Plantillas de layouts |
| **Birds/** | Datos locales de especies de aves |

---

## Configuración

### Variables de Entorno
Crea un archivo `.env` en la raíz de `piopio/`:

```
FIREBASE_PROJECT_ID=tu-proyecto-id
FIREBASE_API_KEY=tu-api-key
```

### Firebase
1. Accede a [Firebase Console](https://console.firebase.google.com)
2. Crea un proyecto
3. Descarga las credenciales (`google-services.json` para Android, `GoogleService-Info.plist` para iOS)
4. Ejecuta `flutterfire configure`

---

## Decisiones Técnicas

### ¿Por qué Flutter?
- **Multiplataforma**: una única base de código para Android, iOS y Web
- **Rendimiento**: compilación nativa
- **Ecosistema**: amplia oferta de paquetes

### ¿Por qué Firebase?
- **Sin servidor propio**: infraestructura gestionada
- **Tiempo real**: sincronización de datos
- **Seguridad**: autenticación integrada y reglas de seguridad

### ¿Por qué Dart?
- **Tipado fuerte**: código más seguro y mantenible
- **Compilación AOT**: mejor rendimiento en dispositivos móviles
- **Sintaxis familiar**: similar a Java, Kotlin y C#

---

## Seguridad

- Autenticación con Google Sign-In
- Tokens seguros mediante Firebase Auth
- Reglas de seguridad en Firestore
- Comunicación cifrada (HTTPS)
- Validación de entrada en el cliente

Las credenciales no se versionan:
```
firebase_options.dart → incluido en .gitignore
google-services.json  → no versionado
```

---

## Limitaciones Conocidas

Estado final del proyecto al momento de su cierre:
- Los mapas y la guía de especies no se implementaron
- Límite de 50 MB por usuario en Storage
- La versión Web tiene funcionalidad de GPS limitada
- iOS requiere configurar permisos manualmente en `Info.plist`

### Posibles extensiones
El proyecto no continuará, pero quien quiera retomarlo podría considerar:
- Integración con APIs de ornitología (eBird)
- Reconocimiento de especies por IA en fotos
- Funciones de comunidad entre observadores
- Estadísticas de avistamientos
- Modo offline
- Notificaciones de migraciones

---

## Testing y Build

```bash
# Tests
flutter test
flutter test --coverage

# Builds de release
flutter build apk --release   # Android
flutter build ios --release   # iOS
flutter build web --release   # Web
```

---

## Recursos

- [Documentación de Flutter](https://docs.flutter.dev)
- [Firebase para Flutter](https://firebase.google.com/docs/flutter/setup)
- [Dart Language Tour](https://dart.dev/language)
- [Material Design 3](https://m3.material.io/)

---

## Equipo

### Contribuidores
- **Brendan Rubilar**
- **Tomas Cid**
- **Tomás Contreras**
- **Leonardo Lovera**
- **Alberto Ferrada**
- **Raul Zapata**
- **Claudia Cser**

Agradecemos a la comunidad de Flutter y a los observadores de aves que aportaron datos y retroalimentación durante el desarrollo.

---

## Licencia

Este proyecto está bajo la licencia **MIT**. Ver el archivo [LICENSE](LICENSE) para más detalles.
