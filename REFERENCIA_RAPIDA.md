# 📚 Referencia Rápida - GreenGo Logistics

## Estructura de Carpetas

```
lib/
├── main.dart                      # Punto de entrada
│
├── theme/
│   └── app_theme.dart            # Colores, tipografías, temas
│
├── models/
│   └── delivery_model.dart        # Delivery class y DeliveryStatus enum
│
├── providers/
│   └── delivery_provider.dart     # ChangeNotifier para estado
│
├── screens/
│   ├── home_screen.dart          # Pantalla principal con navegación
│   ├── delivery_driver_screen.dart  # Vista del repartidor
│   └── supervisor_screen.dart    # Vista del supervisor
│
└── widgets/
    ├── delivery_card.dart        # Tarjeta de entrega
    ├── animated_progress_bar.dart # Barra de progreso
    └── stat_card.dart            # Tarjeta de estadística
```

---

## 🎨 Colores Principales

| Color | Valor Hex | Uso |
|-------|-----------|-----|
| Primary | `#4CAF50` | Botones, acciones principales |
| Orange | `#FF9800` | Estado urgente, alerta |
| Red | `#F44336` | Problemas, errores |
| Blue | `#2196F3` | Estado en curso |
| Green | `#4CAF50` | Completado, éxito |

### En código:
```dart
// Acceso a colores
AppTheme.primary        // Verde principal
AppTheme.accentOrange   // Naranja urgente
AppTheme.accentRed      // Rojo problemas
AppTheme.accentBlue     // Azul en curso
AppTheme.successGreen   // Verde éxito
```

---

## 📊 Estados de Entrega

```dart
enum DeliveryStatus {
  pending,      // Pendiente (reloj naranja)
  inProgress,   // En curso (camión azul)
  completed,    // Completada (check verde)
  problem,      // Problema (error rojo)
}

// Acceso a propiedades
delivery.status.label   // "Completado", "Pendiente", etc.
delivery.status.icon    // Nombre del ícono Material
```

---

## 🎯 Métodos Principales del Provider

```dart
// Crear provider
final provider = DeliveryProvider();

// Obtener datos
provider.deliveries              // Lista completa
provider.pendingDeliveries       // Solo pendientes
provider.completedDeliveries     // Solo completadas
provider.completionPercentage    // Porcentaje 0-100
provider.completedCount          // Número completadas
provider.pendingCount            // Número pendientes
provider.totalDeliveries         // Total

// Modificar datos
provider.markDeliveryAsCompleted(deliveryId)
provider.updateDeliveryStatus(deliveryId, newStatus)
provider.addDelivery(delivery)
provider.removeDelivery(deliveryId)
provider.resetDeliveries()
```

---

## 🧩 Usar DeliveryProvider en Widgets

### Con ListenableBuilder
```dart
ListenableBuilder(
  listenable: deliveryProvider,
  builder: (context, child) {
    // Se reconstruye cuando notifyListeners() es llamado
    return ListView.builder(
      itemCount: deliveryProvider.pendingDeliveries.length,
      itemBuilder: (context, index) {
        final delivery = deliveryProvider.pendingDeliveries[index];
        return DeliveryCard(delivery: delivery);
      },
    );
  },
)
```

### Con setState
```dart
void markComplete(String id) {
  deliveryProvider.markDeliveryAsCompleted(id);
  setState(() {}); // Reconstruye el widget
}
```

---

## 🎨 Temas y Colores

### Cambiar colores globalmente
```dart
// En app_theme.dart, edita:
static const Color primary = Color(0xFF4CAF50);

// Se aplica a toda la app automáticamente
```

### Acceder al tema actual
```dart
Theme.of(context).primaryColor
Theme.of(context).brightness       // Brightness.light o .dark
Theme.of(context).textTheme.bodyLarge
```

### Tema oscuro automático
```dart
// En main.dart:
themeMode: ThemeMode.system,  // Sigue el tema del sistema
```

---

## 📱 Componentes Principales

### DeliveryCard
```dart
DeliveryCard(
  delivery: delivery,
  onCompleted: () {
    // Acción al completar
    provider.markDeliveryAsCompleted(delivery.id);
  },
  onTap: () {
    // Acción al tocar la tarjeta
  },
)
```

### AnimatedProgressBar
```dart
AnimatedProgressBar(
  percentage: 75.5,
  animationDuration: Duration(milliseconds: 1500),
)
```

### StatCard
```dart
StatCard(
  label: 'Completadas',
  value: 90,
  color: AppTheme.primary,
  icon: Icons.check_circle,
)
```

---

## 🔄 Flujo de Datos

```
1. Usuario toca "Marcar Completada"
   ↓
2. onCompleted() callback se ejecuta
   ↓
3. provider.markDeliveryAsCompleted(id)
   ↓
4. Provider actualiza la lista interna
   ↓
5. notifyListeners() es llamado
   ↓
6. ListenableBuilder reconstruye el widget
   ↓
7. UI se actualiza automáticamente
   ↓
8. SnackBar muestra confirmación
```

---

## 🎬 Animaciones Utilizadas

### FadeTransition
```dart
FadeTransition(
  opacity: animationController,
  child: Text('Aparece gradualmente'),
)
```

### SlideTransition
```dart
SlideTransition(
  position: Tween<Offset>(
    begin: Offset(0.3, 0),
    end: Offset.zero,
  ).animate(animationController),
  child: DeliveryCard(...),
)
```

### ScaleTransition
```dart
ScaleTransition(
  scale: animationController,
  child: StatCard(...),
)
```

---

## 📋 Estructura del Modelo Delivery

```dart
Delivery(
  id: '1',                              // Único identificador
  orderId: '#1024',                     // ID visible del pedido
  customerName: 'Ana Pérez',            // Nombre del cliente
  address: 'Av. Siempreviva 742',       // Dirección completa
  phone: '+57 310 1234567',             // Teléfono de contacto
  deliveryPerson: 'Carlos R.',          // Repartidor asignado
  status: DeliveryStatus.pending,       // Estado actual
  timeSlotStart: DateTime(...),         // Hora inicio
  timeSlotEnd: DateTime(...),           // Hora fin
  notes: 'Instrucciones especiales',    // Notas opcionales
  isUrgent: true,                       // Marca de urgencia
)
```

---

## 🔧 Métodos Útiles

### Obtener rango de tiempo
```dart
delivery.timeRange  // "14:00 - 14:30"
```

### Copiar y modificar
```dart
final updated = delivery.copyWith(
  status: DeliveryStatus.completed,
  notes: 'Entregado con éxito',
);
```

### Filtrar entregas
```dart
// Pendientes
final pending = provider.deliveries
    .where((d) => d.status == DeliveryStatus.pending)
    .toList();

// Por urgencia
final urgent = provider.deliveries
    .where((d) => d.isUrgent)
    .toList();
```

---

## 🎯 Casos de Uso Comunes

### 1. Agregar nueva entrega
```dart
final newDelivery = Delivery(
  id: '10',
  orderId: '#1030',
  customerName: 'Nuevo Cliente',
  address: 'Dirección',
  phone: '+57 300 0000000',
  deliveryPerson: 'Repartidor',
  status: DeliveryStatus.pending,
  timeSlotStart: DateTime.now(),
  timeSlotEnd: DateTime.now().add(Duration(minutes: 30)),
);
provider.addDelivery(newDelivery);
```

### 2. Marcar como completada
```dart
provider.markDeliveryAsCompleted('1');
```

### 3. Actualizar a problema
```dart
provider.updateDeliveryStatus('3', DeliveryStatus.problem);
```

### 4. Contar por estado
```dart
final completedCount = provider.deliveries
    .where((d) => d.status == DeliveryStatus.completed)
    .length;
```

### 5. Filtrar urgentes pendientes
```dart
final urgentPending = provider.deliveries
    .where((d) => d.isUrgent && d.status == DeliveryStatus.pending)
    .toList();
```

---

## 📊 Estadísticas Calculadas

```dart
// Proporción completadas
double percentage = (completed / total) * 100;

// Estimado de tiempo restante
int remainingDeliveries = total - completed;

// Entregas por estado
int pending = deliveries
    .where((d) => d.status == DeliveryStatus.pending)
    .length;

int inProgress = deliveries
    .where((d) => d.status == DeliveryStatus.inProgress)
    .length;

int problems = deliveries
    .where((d) => d.status == DeliveryStatus.problem)
    .length;
```

---

## 🚀 Mejoras Futuras Rápidas

### Agregar búsqueda
```dart
final filtered = provider.deliveries
    .where((d) => d.customerName.toLowerCase().contains(searchTerm))
    .toList();
```

### Ordenar por prioridad
```dart
final sorted = provider.deliveries
  ..sort((a, b) {
    if (a.isUrgent && !b.isUrgent) return -1;
    if (!a.isUrgent && b.isUrgent) return 1;
    return a.timeSlotStart.compareTo(b.timeSlotStart);
  });
```

### Exportar a JSON
```dart
final json = jsonEncode(provider.deliveries.map((d) => {
  'orderId': d.orderId,
  'customer': d.customerName,
  'status': d.status.label,
}).toList());
```

---

## 🐛 Debugging

### Imprimir estado actual
```dart
debugPrint('Total: ${provider.totalDeliveries}');
debugPrint('Completadas: ${provider.completedCount}');
debugPrint('Pendientes: ${provider.pendingCount}');
provider.deliveries.forEach((d) {
  debugPrint('${d.orderId}: ${d.status.label}');
});
```

### DevTools
```powershell
flutter run
# En los logs, busca: "Launching DevTools..."
```

### Hot Reload
```
Presiona 'r' en terminal para recargar instantáneamente
```

---

## 📱 Responsive Design

La app se adapta automáticamente a:
- 📱 Teléfonos (retrato y paisaje)
- 📲 Tablets
- 🌙 Modo oscuro
- 💻 Diferentes tamaños de pantalla

No se requiere código especial, Flutter lo maneja automáticamente.

---

## ✨ Tips y Trucos

1. **Usar const para widgets estáticos** = mejor rendimiento
2. **Evitar rebuilds innecesarios** = usar `const` key
3. **Animar solo lo necesario** = evita mucha carga
4. **Nombres descriptivos** = código más mantenible
5. **Separar componentes** = widgets reutilizables

---

**Esta referencia rápida cubre los 80% de lo que usarás en la app. 📚**
