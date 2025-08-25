class Sensor {
  final String id;
  final String name;
  final String type;
  final double value;
  final String unit;
  final String status;
  final int? batteryLevel;
  final String loteName;
  final String fincaName;
  final DateTime lastReading;

  Sensor({
    required this.id,
    required this.name,
    required this.type,
    required this.value,
    required this.unit,
    required this.status,
    this.batteryLevel,
    required this.loteName,
    required this.fincaName,
    required this.lastReading,
  });

  factory Sensor.fromJson(Map<String, dynamic> json) {
    return Sensor(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      type: json['type'] ?? '',
      value: (json['value'] ?? 0).toDouble(),
      unit: json['unit'] ?? '',
      status: json['status'] ?? 'offline',
      batteryLevel: json['batteryLevel'],
      loteName: json['loteName'] ?? '',
      fincaName: json['fincaName'] ?? '',
      lastReading: json['lastReading'] != null 
          ? DateTime.parse(json['lastReading']) 
          : DateTime.now(),
    );
  }

  String get typeDisplayName {
    switch (type) {
      case 'temperature':
        return 'Temperatura';
      case 'humidity':
        return 'Humedad';
      case 'ph':
        return 'pH';
      case 'flow':
        return 'Flujo';
      default:
        return 'Sensor';
    }
  }

  String get statusDisplayName {
    switch (status) {
      case 'online':
        return 'En línea';
      case 'warning':
        return 'Alerta';
      case 'offline':
        return 'Desconectado';
      default:
        return 'Desconocido';
    }
  }
}
