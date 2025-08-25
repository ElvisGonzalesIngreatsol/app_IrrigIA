# IrrigIa Móvil

Aplicación móvil simplificada para el sistema de riego inteligente IrrigIa.

## Características Principales

### 🎯 Funcionalidades Esenciales
- **Dashboard Simplificado**: Vista rápida de estadísticas clave
- **Control de Válvulas**: Encender/apagar válvulas desde el móvil
- **Monitoreo de Sensores**: Ver lecturas actuales de temperatura, humedad, pH
- **Notificaciones**: Alertas críticas del sistema

### 📱 Optimizado para Móvil
- Interfaz intuitiva y táctil
- Navegación por pestañas
- Diseño responsive
- Controles grandes y fáciles de usar

## Diferencias con la Aplicación Web

| Característica | Web | Móvil |
|---|---|---|
| **Público objetivo** | Administradores, análisis detallado | Operadores de campo, control rápido |
| **Dashboard** | Completo con gráficos y análisis | Simplificado con métricas clave |
| **Control de válvulas** | Gestión completa con filtros | Control básico on/off |
| **Sensores** | Vista detallada con filtros | Lecturas actuales simples |
| **Gestión** | Fincas, lotes, usuarios | No incluido |
| **Reportes** | Análisis avanzado, exportación | No incluido |
| **Mapas** | Visualización completa | No incluido |
| **Calendario** | Programación avanzada | No incluido |

## Justificación para Ambas Plataformas

### 🌐 Aplicación Web
- **Para**: Administradores, técnicos, oficina
- **Uso**: Análisis detallado, configuración, reportes
- **Ventajas**: Pantalla grande, teclado, análisis complejo

### 📱 Aplicación Móvil  
- **Para**: Operadores de campo, supervisores
- **Uso**: Control rápido, monitoreo básico, alertas
- **Ventajas**: Portabilidad, uso en campo, respuesta rápida

## Instalación

\`\`\`bash
# Clonar el repositorio
git clone [repo-url]

# Navegar al directorio de Flutter
cd flutter_app

# Instalar dependencias
flutter pub get

# Ejecutar la aplicación
flutter run
\`\`\`

## Credenciales de Prueba

- **Admin**: admin@irrigia.com / admin123
- **Cliente**: cliente@irrigia.com / cliente123

## Tecnologías

- **Flutter**: Framework de desarrollo móvil
- **Material Design**: Sistema de diseño
- **SharedPreferences**: Almacenamiento local
- **HTTP**: Comunicación con API (simulada)

## Estructura del Proyecto

\`\`\`
lib/
├── main.dart                 # Punto de entrada
├── models/                   # Modelos de datos
├── screens/                  # Pantallas principales
├── services/                 # Servicios (API, auth)
├── widgets/                  # Componentes reutilizables
└── utils/                    # Utilidades y tema
