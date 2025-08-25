class Valve {
  final String id;
  final String name;
  final String type;
  final bool isOpen;
  final double flowRate;
  final double pressure;
  final String status;
  final String loteName;
  final String fincaName;
  final DateTime? lastActivity;

  Valve({
    required this.id,
    required this.name,
    required this.type,
    required this.isOpen,
    required this.flowRate,
    required this.pressure,
    required this.status,
    required this.loteName,
    required this.fincaName,
    this.lastActivity,
  });

  factory Valve.fromJson(Map<String, dynamic> json) {
    return Valve(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      type: json['tipo'] ?? 'goteo',
      isOpen: json['isOpen'] ?? false,
      flowRate: (json['flowRate'] ?? 0).toDouble(),
      pressure: (json['presion'] ?? 0).toDouble(),
      status: json['status'] ?? 'normal',
      loteName: json['loteName'] ?? '',
      fincaName: json['fincaName'] ?? '',
      lastActivity: json['lastActivity'] != null 
          ? DateTime.parse(json['lastActivity']) 
          : null,
    );
  }

  String get typeDisplayName {
    switch (type) {
      case 'aspersion':
        return 'Aspersión';
      case 'goteo':
        return 'Goteo';
      case 'microaspersion':
        return 'Microaspersión';
      default:
        return 'Desconocido';
    }
  }

  String get statusDisplayName {
    switch (status) {
      case 'maintenance':
        return 'Mantenimiento';
      case 'normal':
        return isOpen ? 'Regando' : 'Detenida';
      default:
        return 'Desconocido';
    }
  }
}
