import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/irrigation_service.dart';
import '../models/valve_model.dart';
import '../models/sensor_model.dart';
import '../utils/theme.dart';
import '../widgets/dashboard_card.dart';
import '../widgets/valve_control_card.dart';
import '../widgets/sensor_card.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  List<Valve> _valves = [];
  List<Sensor> _sensors = [];
  bool _isLoading = true;
  String _userName = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final userData = await AuthService.getCurrentUser();
      final valvesData = await IrrigationService.getValves();
      final sensorsData = await IrrigationService.getSensors();

      setState(() {
        _userName = userData['name'] ?? 'Usuario';
        _valves = valvesData;
        _sensors = sensorsData;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showErrorSnackBar('Error al cargar datos');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }

  Future<void> _logout() async {
    await AuthService.logout();
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('IrrigIa Móvil'),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _loadData,
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'logout') {
                _logout();
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: AppTheme.primaryGreen),
                    SizedBox(width: 8),
                    Text('Cerrar Sesión'),
                  ],
                ),
              ),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(icon: Icon(Icons.dashboard), text: 'Dashboard'),
            Tab(icon: Icon(Icons.water_drop), text: 'Válvulas'),
            Tab(icon: Icon(Icons.sensors), text: 'Sensores'),
          ],
        ),
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [
                _buildDashboardTab(),
                _buildValvesTab(),
                _buildSensorsTab(),
              ],
            ),
    );
  }

  Widget _buildDashboardTab() {
    final activeValves = _valves.where((v) => v.isOpen).length;
    final totalFlow = _valves
        .where((v) => v.isOpen)
        .fold(0.0, (sum, v) => sum + v.flowRate);
    final onlineSensors = _sensors.where((s) => s.status == 'online').length;
    final alerts = _valves.where((v) => v.status == 'maintenance').length +
        _sensors.where((s) => s.status == 'warning').length;

    return RefreshIndicator(
      onRefresh: _loadData,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Saludo
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.primaryGreen, AppTheme.sageGreen],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '¡Hola, ${_userName.split(' ')[0]}! 🌱',
                    style: TextStyle(
                      color: AppTheme.lightCream,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Control rápido de tu sistema de riego',
                    style: TextStyle(
                      color: AppTheme.lightCream.withOpacity(0.9),
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            // Estadísticas principales
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.2,
              children: [
                DashboardCard(
                  title: 'Válvulas Activas',
                  value: '$activeValves',
                  subtitle: 'de ${_valves.length} válvulas',
                  icon: Icons.water_drop,
                  color: AppTheme.blueAccent,
                ),
                DashboardCard(
                  title: 'Flujo Total',
                  value: '${totalFlow.toStringAsFixed(1)}',
                  subtitle: 'L/min',
                  icon: Icons.speed,
                  color: Colors.cyan,
                ),
                DashboardCard(
                  title: 'Sensores Online',
                  value: '$onlineSensors',
                  subtitle: 'de ${_sensors.length} sensores',
                  icon: Icons.sensors,
                  color: Colors.green,
                ),
                DashboardCard(
                  title: 'Alertas',
                  value: '$alerts',
                  subtitle: 'requieren atención',
                  icon: Icons.warning,
                  color: Colors.orange,
                ),
              ],
            ),
            SizedBox(height: 20),

            // Válvulas activas
            if (activeValves > 0) ...[
              Text(
                'Válvulas Regando Ahora',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: 12),
              ...(_valves.where((v) => v.isOpen).take(3).map((valve) => 
                Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: ValveControlCard(
                    valve: valve,
                    onToggle: (valveId) => _toggleValve(valveId),
                    compact: true,
                  ),
                ),
              )),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildValvesTab() {
    return RefreshIndicator(
      onRefresh: _loadData,
      child: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: _valves.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: ValveControlCard(
              valve: _valves[index],
              onToggle: (valveId) => _toggleValve(valveId),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSensorsTab() {
    return RefreshIndicator(
      onRefresh: _loadData,
      child: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: _sensors.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: SensorCard(sensor: _sensors[index]),
          );
        },
      ),
    );
  }

  Future<void> _toggleValve(String valveId) async {
    try {
      await IrrigationService.toggleValve(valveId);
      await _loadData();
      _showSuccessSnackBar('Estado de válvula actualizado');
    } catch (e) {
      _showErrorSnackBar('Error al cambiar estado de válvula');
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
