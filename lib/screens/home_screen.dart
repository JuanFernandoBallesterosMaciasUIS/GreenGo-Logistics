import 'package:flutter/material.dart';
import '../models/delivery_model.dart';
import '../providers/delivery_provider.dart';
import '../theme/app_theme.dart';
import 'delivery_driver_screen.dart';
import 'supervisor_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late DeliveryProvider _deliveryProvider;
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _deliveryProvider = DeliveryProvider();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 2,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.two_wheeler,
              color: AppTheme.primary,
              size: 28,
            ),
            const SizedBox(width: 8),
            const Text('GreenGo Logistics'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Resetear entregas',
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('¿Resetear entregas?'),
                  content: const Text(
                    'Esto volverá a cargar todas las entregas de prueba.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancelar'),
                    ),
                    TextButton(
                      onPressed: () {
                        _deliveryProvider.resetDeliveries();
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('✓ Entregas reseteadas'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      child: const Text('Resetear'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: _deliveryProvider,
        builder: (context, child) {
          return IndexedStack(
            index: _selectedTabIndex,
            children: [
              DeliveryDriverScreen(deliveryProvider: _deliveryProvider),
              SupervisorScreen(deliveryProvider: _deliveryProvider),
            ],
          );
        },
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTabIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedTabIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.local_shipping),
            label: 'Repartidor',
          ),
          NavigationDestination(
            icon: Icon(Icons.dashboard),
            label: 'Supervisor',
          ),
        ],
      ),
    );
  }
}
