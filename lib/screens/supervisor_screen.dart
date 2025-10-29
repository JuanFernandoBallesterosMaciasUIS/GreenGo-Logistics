import 'dart:math';
import 'package:flutter/material.dart';
import '../../models/delivery_model.dart';
import '../../providers/delivery_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/delivery_card.dart';
import '../../widgets/animated_progress_bar.dart';
import '../../widgets/stat_card.dart';

class SupervisorScreen extends StatefulWidget {
  final DeliveryProvider deliveryProvider;

  const SupervisorScreen({
    Key? key,
    required this.deliveryProvider,
  }) : super(key: key);

  @override
  State<SupervisorScreen> createState() => _SupervisorScreenState();
}

class _SupervisorScreenState extends State<SupervisorScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  DeliveryStatus? _filterStatus;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  List<Delivery> _getFilteredDeliveries() {
    if (_filterStatus == null) {
      return widget.deliveryProvider.deliveries;
    }
    return widget.deliveryProvider.deliveries
        .where((d) => d.status == _filterStatus)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final deliveryProvider = widget.deliveryProvider;
    final completed = deliveryProvider.completedCount;
    final pending = deliveryProvider.pendingCount;
    final total = deliveryProvider.totalDeliveries;
    final percentage = deliveryProvider.completionPercentage;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          FadeTransition(
            opacity: _animationController,
            child: Text(
              'Panel de Supervisor',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),

          // Progress Section
          FadeTransition(
            opacity: _animationController,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppTheme.cardDark
                    : Colors.green.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.primary.withOpacity(0.3),
                ),
              ),
              child: AnimatedProgressBar(percentage: percentage),
            ),
          ),
          const SizedBox(height: 24),

          // Stats Grid
          ScaleTransition(
            scale: _animationController,
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                StatCard(
                  label: 'Total',
                  value: total,
                  color: Colors.blue,
                  icon: Icons.local_shipping,
                ),
                StatCard(
                  label: 'Completadas',
                  value: completed,
                  color: AppTheme.primary,
                  icon: Icons.check_circle,
                ),
                StatCard(
                  label: 'Pendientes',
                  value: pending,
                  color: AppTheme.accentOrange,
                  icon: Icons.schedule,
                ),
                StatCard(
                  label: 'Problemas',
                  value: deliveryProvider.deliveries
                      .where((d) => d.status == DeliveryStatus.problem)
                      .length,
                  color: AppTheme.accentRed,
                  icon: Icons.error,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Filter Buttons
          FadeTransition(
            opacity: _animationController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Filtrar por estado',
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildFilterButton(context, null, 'Todas'),
                    _buildFilterButton(
                      context,
                      DeliveryStatus.pending,
                      'Pendientes',
                    ),
                    _buildFilterButton(
                      context,
                      DeliveryStatus.completed,
                      'Completadas',
                    ),
                    _buildFilterButton(
                      context,
                      DeliveryStatus.problem,
                      'Problemas',
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Deliveries List
          FadeTransition(
            opacity: _animationController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Todas las entregas',
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _getFilteredDeliveries().length.toString(),
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
          ..._buildDeliveriesList(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildFilterButton(
    BuildContext context,
    DeliveryStatus? status,
    String label,
  ) {
    final isActive = _filterStatus == status;

    return FilterChip(
      label: Text(label),
      selected: isActive,
      onSelected: (selected) {
        setState(() {
          _filterStatus = selected ? status : null;
        });
      },
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? Colors.grey[800]
          : Colors.grey[200],
      selectedColor: AppTheme.primary.withOpacity(0.3),
      labelStyle: TextStyle(
        color: isActive ? AppTheme.primary : null,
        fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }

  List<Widget> _buildDeliveriesList() {
    final filteredDeliveries = _getFilteredDeliveries();

    if (filteredDeliveries.isEmpty) {
      return [
        Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              children: [
                Icon(
                  Icons.inbox,
                  size: 64,
                  color: Colors.grey.withOpacity(0.5),
                ),
                const SizedBox(height: 16),
                Text(
                  'No hay entregas con este filtro',
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ];
    }

    return filteredDeliveries.asMap().entries.map((entry) {
      final index = entry.key;
      final delivery = entry.value;

      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(-0.3, 0),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Interval(
              index * 0.08,
              min(1.0, (index + 1) * 0.08 + 0.4),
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
                  content: Text('✓ ${delivery.orderId} completada'),
                  duration: const Duration(seconds: 2),
                  backgroundColor: AppTheme.primary,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
        ),
      );
    }).toList();
  }
}
