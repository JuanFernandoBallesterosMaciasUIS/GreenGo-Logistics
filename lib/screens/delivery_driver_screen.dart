import 'dart:math';
import 'package:flutter/material.dart';
import '../../models/delivery_model.dart';
import '../../providers/delivery_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/delivery_card.dart';
import '../../widgets/animated_progress_bar.dart';

class DeliveryDriverScreen extends StatefulWidget {
  final DeliveryProvider deliveryProvider;

  const DeliveryDriverScreen({
    Key? key,
    required this.deliveryProvider,
  }) : super(key: key);

  @override
  State<DeliveryDriverScreen> createState() => _DeliveryDriverScreenState();
}

class _DeliveryDriverScreenState extends State<DeliveryDriverScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _animationController.forward();
  }

  @override
  void didUpdateWidget(DeliveryDriverScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.deliveryProvider != widget.deliveryProvider) {
      _animationController.reset();
      _animationController.forward();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pendingDeliveries = widget.deliveryProvider.pendingDeliveries;
    final totalPending = pendingDeliveries.length;

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: totalPending + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeTransition(
                opacity: _animationController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Entregas Pendientes',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppTheme.cardDark
                            : Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.blue.withOpacity(0.3),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                color: Colors.blue,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Tienes $totalPending ${totalPending == 1 ? 'entrega' : 'entregas'} pendiente${totalPending == 1 ? '' : 's'}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: Colors.blue,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          if (totalPending > 0)
                            Text(
                              'Toca en "Marcar Completada" cuando finalices cada entrega',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(fontStyle: FontStyle.italic),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          );
        }

        final deliveryIndex = index - 1;
        final delivery = pendingDeliveries[deliveryIndex];

        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.3, 0),
            end: Offset.zero,
          ).animate(
            CurvedAnimation(
              parent: _animationController,
              curve: Interval(
                deliveryIndex * 0.1,
                min(1.0, (deliveryIndex + 1) * 0.1 + 0.5),
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: DeliveryCard(
              delivery: delivery,
              onCompleted: () {
                widget.deliveryProvider.markDeliveryAsCompleted(delivery.id);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content:
                        Text('✓ ${delivery.orderId} marcada como completada'),
                    duration: const Duration(seconds: 2),
                    backgroundColor: AppTheme.primary,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
