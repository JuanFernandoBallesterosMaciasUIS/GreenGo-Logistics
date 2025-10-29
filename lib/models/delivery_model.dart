enum DeliveryStatus {
  pending,
  inProgress,
  completed,
  problem,
}

extension DeliveryStatusExtension on DeliveryStatus {
  String get label {
    switch (this) {
      case DeliveryStatus.pending:
        return 'Pendiente';
      case DeliveryStatus.inProgress:
        return 'En curso';
      case DeliveryStatus.completed:
        return 'Completado';
      case DeliveryStatus.problem:
        return 'Problema';
    }
  }

  String get icon {
    switch (this) {
      case DeliveryStatus.pending:
        return 'schedule';
      case DeliveryStatus.inProgress:
        return 'local_shipping';
      case DeliveryStatus.completed:
        return 'check_circle';
      case DeliveryStatus.problem:
        return 'error';
    }
  }
}

class Delivery {
  final String id;
  final String orderId;
  final String customerName;
  final String address;
  final String phone;
  final String deliveryPerson;
  final DeliveryStatus status;
  final DateTime timeSlotStart;
  final DateTime timeSlotEnd;
  final String notes;
  final bool isUrgent;

  Delivery({
    required this.id,
    required this.orderId,
    required this.customerName,
    required this.address,
    required this.phone,
    required this.deliveryPerson,
    required this.status,
    required this.timeSlotStart,
    required this.timeSlotEnd,
    this.notes = '',
    this.isUrgent = false,
  });

  Delivery copyWith({
    String? id,
    String? orderId,
    String? customerName,
    String? address,
    String? phone,
    String? deliveryPerson,
    DeliveryStatus? status,
    DateTime? timeSlotStart,
    DateTime? timeSlotEnd,
    String? notes,
    bool? isUrgent,
  }) {
    return Delivery(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      customerName: customerName ?? this.customerName,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      deliveryPerson: deliveryPerson ?? this.deliveryPerson,
      status: status ?? this.status,
      timeSlotStart: timeSlotStart ?? this.timeSlotStart,
      timeSlotEnd: timeSlotEnd ?? this.timeSlotEnd,
      notes: notes ?? this.notes,
      isUrgent: isUrgent ?? this.isUrgent,
    );
  }

  String get timeRange {
    final start =
        '${timeSlotStart.hour.toString().padLeft(2, '0')}:${timeSlotStart.minute.toString().padLeft(2, '0')}';
    final end =
        '${timeSlotEnd.hour.toString().padLeft(2, '0')}:${timeSlotEnd.minute.toString().padLeft(2, '0')}';
    return '$start - $end';
  }
}
