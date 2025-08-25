import 'package:flutter/material.dart';
import '../models/valve_model.dart';
import '../utils/theme.dart';

class ValveControlCard extends StatelessWidget {
  final Valve valve;
  final Function(String) onToggle;
  final bool compact;

  const ValveControlCard({
    Key? key,
    required this.valve,
    required this.onToggle,
    this.compact = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(compact ? 12 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  _getValveIcon(),
                  color: valve.isOpen ? AppTheme.blueAccent : Colors.grey,
                  size: compact ? 20 : 24,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        valve.name,
                        style: TextStyle(
                          fontSize: compact ? 14 : 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${valve.loteName} - ${valve.fincaName}',
                        style: TextStyle(
                          fontSize: compact ? 11 : 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _getStatusColor(),
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
            
            if (!compact) ...[
              SizedBox(height: 12),
              
              // Métricas
              Row(
                children: [
                  Expanded(
                    child: _buildMetric(
                      'Flujo',
                      '${valve.flowRate.toStringAsFixed(1)} L/min',
                      Icons.speed,
                    ),
                  ),
                  Expanded(
                    child: _buildMetric(
                      'Presión',
                      '${valve.pressure.toStringAsFixed(1)} bar',
                      Icons.gauge,
                    ),
                  ),
                  Expanded(
                    child: _buildMetric(
                      'Tipo',
                      valve.typeDisplayName,
                      Icons.category,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
            ],

            // Control
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      valve.statusDisplayName,
                      style: TextStyle(
                        fontSize: compact ? 12 : 14,
                        fontWeight: FontWeight.w600,
                        color: _getStatusColor(),
                      ),
                    ),
                    if (valve.lastActivity != null)
                      Text(
                        'Última: ${_formatTime(valve.lastActivity!)}',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey[600],
                        ),
                      ),
                  ],
                ),
                Switch(
                  value: valve.isOpen,
                  onChanged: valve.status == 'maintenance' 
                      ? null 
                      : (_) => onToggle(valve.id),
                  activeColor: AppTheme.blueAccent,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetric(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  IconData _getValveIcon() {
    switch (valve.type) {
      case 'aspersion':
        return Icons.shower;
      case 'goteo':
        return Icons.water_drop;
      case 'microaspersion':
        return Icons.grain;
      default:
        return Icons.water_drop;
    }
  }

  Color _getStatusColor() {
    if (valve.status == 'maintenance') return Colors.orange;
    return valve.isOpen ? AppTheme.blueAccent : Colors.grey;
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);
    
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h';
    } else {
      return '${difference.inDays}d';
    }
  }
}
