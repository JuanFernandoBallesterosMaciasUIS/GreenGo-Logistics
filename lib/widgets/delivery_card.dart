import 'package:flutter/material.dart';
import '../models/delivery_model.dart';
import '../theme/app_theme.dart';

class DeliveryCard extends StatelessWidget {
  final Delivery delivery;
  final VoidCallback? onCompleted;
  final VoidCallback? onTap;

  const DeliveryCard({
    Key? key,
    required this.delivery,
    this.onCompleted,
    this.onTap,
  }) : super(key: key);

  Color _getStatusColor() {
    switch (delivery.status) {
      case DeliveryStatus.completed:
        return AppTheme.successGreen;
      case DeliveryStatus.pending:
        return AppTheme.accentOrange;
      case DeliveryStatus.inProgress:
        return AppTheme.accentBlue;
      case DeliveryStatus.problem:
        return AppTheme.accentRed;
    }
  }

  Color _getIconBackgroundColor() {
    switch (delivery.status) {
      case DeliveryStatus.completed:
        return AppTheme.successGreen.withOpacity(0.2);
      case DeliveryStatus.pending:
        return AppTheme.accentOrange.withOpacity(0.2);
      case DeliveryStatus.inProgress:
        return AppTheme.accentBlue.withOpacity(0.2);
      case DeliveryStatus.problem:
        return AppTheme.accentRed.withOpacity(0.2);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = delivery.isUrgent ? AppTheme.accentOrange : null;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: borderColor != null
            ? BorderSide(color: borderColor, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Header with icon and status
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: _getIconBackgroundColor(),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      _getIconData(),
                      color: _getStatusColor(),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              delivery.orderId,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            if (delivery.isUrgent)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.accentOrange.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  'Urgente',
                                  style: TextStyle(
                                    color: AppTheme.accentOrange,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          delivery.customerName,
                          style: Theme.of(context).textTheme.bodyMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Details
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.color
                        ?.withOpacity(0.7),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      delivery.address,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontSize: 13),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.schedule,
                    size: 16,
                    color: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.color
                        ?.withOpacity(0.7),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    delivery.timeRange,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontSize: 13),
                  ),
                  const Spacer(),
                  Text(
                    delivery.status.label,
                    style: TextStyle(
                      color: _getStatusColor(),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              if (delivery.notes.isNotEmpty) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.accentRed.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.warning_outlined,
                        size: 16,
                        color: AppTheme.accentRed,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          delivery.notes,
                          style: TextStyle(
                            color: AppTheme.accentRed,
                            fontSize: 12,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              // Action button
              if (delivery.status != DeliveryStatus.completed &&
                  onCompleted != null) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: ElevatedButton.icon(
                    onPressed: onCompleted,
                    icon: const Icon(Icons.check_circle, size: 18),
                    label: const Text('Marcar Completada'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  IconData _getIconData() {
    switch (delivery.status) {
      case DeliveryStatus.completed:
        return Icons.check_circle;
      case DeliveryStatus.pending:
        return Icons.schedule;
      case DeliveryStatus.inProgress:
        return Icons.local_shipping;
      case DeliveryStatus.problem:
        return Icons.error;
    }
  }
}
