import 'package:flutter/material.dart';
import '../models/delivery_model.dart';

class DeliveryProvider extends ChangeNotifier {
  List<Delivery> _deliveries = [];

  DeliveryProvider() {
    _initializeDeliveries();
  }

  List<Delivery> get deliveries => _deliveries;

  List<Delivery> get pendingDeliveries =>
      _deliveries.where((d) => d.status != DeliveryStatus.completed).toList();

  List<Delivery> get completedDeliveries =>
      _deliveries.where((d) => d.status == DeliveryStatus.completed).toList();

  int get totalDeliveries => _deliveries.length;
  int get completedCount => completedDeliveries.length;
  int get pendingCount => pendingDeliveries.length;

  double get completionPercentage =>
      totalDeliveries == 0 ? 0 : (completedCount / totalDeliveries) * 100;

  void _initializeDeliveries() {
    final now = DateTime.now();
    _deliveries = [
      Delivery(
        id: '1',
        orderId: '#1024',
        customerName: 'Ana Pérez',
        address: 'Av. Siempreviva 742',
        phone: '+57 310 1234567',
        deliveryPerson: 'Carlos R.',
        status: DeliveryStatus.pending,
        timeSlotStart: now.add(const Duration(hours: 1)),
        timeSlotEnd: now.add(const Duration(hours: 1, minutes: 30)),
        isUrgent: true,
      ),
      Delivery(
        id: '2',
        orderId: '#1025',
        customerName: 'Juan Rodríguez',
        address: 'C. Falsa 123',
        phone: '+57 312 7654321',
        deliveryPerson: 'Lucía M.',
        status: DeliveryStatus.pending,
        timeSlotStart: now.add(const Duration(hours: 1, minutes: 45)),
        timeSlotEnd: now.add(const Duration(hours: 2)),
        isUrgent: false,
      ),
      Delivery(
        id: '3',
        orderId: '#1026',
        customerName: 'Carlos Sanchez',
        address: 'Calle Luna 45',
        phone: '+57 311 5555555',
        deliveryPerson: 'David S.',
        status: DeliveryStatus.pending,
        timeSlotStart: now.add(const Duration(hours: 2, minutes: 10)),
        timeSlotEnd: now.add(const Duration(hours: 2, minutes: 25)),
        isUrgent: false,
      ),
      Delivery(
        id: '4',
        orderId: '#1021',
        customerName: 'Luisa Martínez',
        address: 'Plaza Mayor 1',
        phone: '+57 313 9999999',
        deliveryPerson: 'Elena G.',
        status: DeliveryStatus.completed,
        timeSlotStart: now.subtract(const Duration(hours: 2)),
        timeSlotEnd: now.subtract(const Duration(hours: 1, minutes: 30)),
        isUrgent: false,
      ),
      Delivery(
        id: '5',
        orderId: '#8B12A5',
        customerName: 'Ana Torres',
        address: 'Cra. 7 #45-32',
        phone: '+57 314 4444444',
        deliveryPerson: 'Carlos R.',
        status: DeliveryStatus.completed,
        timeSlotStart: now.subtract(const Duration(minutes: 30)),
        timeSlotEnd: now,
        isUrgent: false,
      ),
      Delivery(
        id: '6',
        orderId: '#9C23B6',
        customerName: 'Oficinas WeWork',
        address: 'Cl. 93 #45-92',
        phone: '+57 315 3333333',
        deliveryPerson: 'Lucía M.',
        status: DeliveryStatus.inProgress,
        timeSlotStart: now.add(const Duration(minutes: 15)),
        timeSlotEnd: now.add(const Duration(minutes: 30)),
        isUrgent: false,
      ),
      Delivery(
        id: '7',
        orderId: '#3D45F1',
        customerName: 'Javier Pérez',
        address: 'Calle Paz 78',
        phone: '+57 316 2222222',
        deliveryPerson: 'David S.',
        status: DeliveryStatus.problem,
        timeSlotStart: now.subtract(const Duration(minutes: 45)),
        timeSlotEnd: now.subtract(const Duration(minutes: 15)),
        notes: 'Dirección incorrecta en el sistema',
        isUrgent: false,
      ),
      Delivery(
        id: '8',
        orderId: '#A8F0C4',
        customerName: 'Tienda Natura',
        address: 'Centro Comercial Park 50',
        phone: '+57 317 1111111',
        deliveryPerson: 'Elena G.',
        status: DeliveryStatus.completed,
        timeSlotStart: now.subtract(const Duration(hours: 1, minutes: 10)),
        timeSlotEnd: now.subtract(const Duration(minutes: 40)),
        isUrgent: false,
      ),
      Delivery(
        id: '9',
        orderId: '#E5D678',
        customerName: 'Café Central',
        address: 'Cra. 5 #12-45',
        phone: '+57 318 6666666',
        deliveryPerson: 'Carlos R.',
        status: DeliveryStatus.pending,
        timeSlotStart: now.add(const Duration(hours: 3)),
        timeSlotEnd: now.add(const Duration(hours: 3, minutes: 30)),
        isUrgent: false,
      ),
    ];
  }

  void updateDeliveryStatus(String deliveryId, DeliveryStatus newStatus) {
    final index = _deliveries.indexWhere((d) => d.id == deliveryId);
    if (index != -1) {
      _deliveries[index] = _deliveries[index].copyWith(status: newStatus);
      notifyListeners();
    }
  }

  void markDeliveryAsCompleted(String deliveryId) {
    updateDeliveryStatus(deliveryId, DeliveryStatus.completed);
  }

  void addDelivery(Delivery delivery) {
    _deliveries.add(delivery);
    notifyListeners();
  }

  void removeDelivery(String deliveryId) {
    _deliveries.removeWhere((d) => d.id == deliveryId);
    notifyListeners();
  }

  void resetDeliveries() {
    _deliveries.clear();
    _initializeDeliveries();
    notifyListeners();
  }
}
