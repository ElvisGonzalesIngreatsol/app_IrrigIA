import 'package:flutter/material.dart';
import '../models/sensor_model.dart';
import '../utils/theme.dart';

class SensorCard extends StatelessWidget {
  final Sensor sensor;

  const SensorCard({
    Key? key,
    required this.sensor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  _getSensorIcon(),
                  color: _getSensorColor(),
                  size: 24,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sensor.name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${sensor.loteName} - ${sensor.fincaName}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor().withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    sensor.statusDisplayName,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: _getStatusColor(),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),

            // Valor principal
            Center(
              child: Column(
                children: [
                  Text(
                    sensor.value.toStringAsFixed(1),
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: _getSensorColor(),
                    ),
                  ),
                  Text(
                    sensor.unit,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),

            // Información adicional
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tipo',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    Text(
                      sensor.typeDisplayName,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                if (sensor.batteryLevel != null)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.battery_std,
                            size: 16,
                            color: sensor.batteryLevel! < 20 
                                ? Colors.red 
                                : Colors.green,
                          ),
                          SizedBox(width: 4),
                          Text(
                            '${sensor.batteryLevel}%',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: sensor.batteryLevel! < 20 
                                  ? Colors.red 
                                  : Colors.green,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'Batería',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
              ],
            ),
            SizedBox(height: 8),

            // Última lectura
            Text(
              'Última lectura: ${_formatTime(sensor.lastReading)}',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getSensorIcon() {
    switch (sensor.type) {
      case 'temperature':
        return Icons.thermostat;
      case 'humidity':
        return Icons.water_drop;
      case 'ph':
        return Icons.science;
      case 'flow':
        return Icons.speed;
      default:
        return Icons.sensors;
    }
  }

  Color _getSensorColor() {
    switch (sensor.type) {
      case 'temperature':
        if (sensor.value > 30) return Colors.red;
        if (sensor.value < 20) return Colors.blue;
        return Colors.green;
      case 'humidity':
        if (sensor.value < 60) return Colors.red;
        if (sensor.value > 85) return Colors.blue;
        return Colors.green;
      case 'ph':
        if (sensor.value < 6.0 || sensor.value > 7.5) return Colors.red;
        return Colors.green;
      default:
        return AppTheme.primaryGreen;
    }
  }

  Color _getStatusColor() {
    switch (sensor.status) {
      case 'online':
        return Colors.green;
      case 'warning':
        return Colors.orange;
      case 'offline':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);
    
    if (difference.inMinutes < 1) {
      return 'Ahora';
    } else if (difference.inMinutes < 60) {
      return 'Hace ${difference.inMinutes}m';
    } else if (difference.inHours < 24) {
      return 'Hace ${difference.inHours}h';
    } else {
      return 'Hace ${difference.inDays}d';
    }
  }
}
