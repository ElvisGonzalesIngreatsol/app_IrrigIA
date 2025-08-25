import '../models/valve_model.dart';
import '../models/sensor_model.dart';

class IrrigationService {
  // Simulación de datos - en producción conectaría con la API real
  static Future<List<Valve>> getValves() async {
    await Future.delayed(Duration(milliseconds: 500));
    
    return [
      Valve(
        id: '1',
        name: 'Válvula Sector A1',
        type: 'goteo',
        isOpen: true,
        flowRate: 45.2,
        pressure: 2.1,
        status: 'normal',
        loteName: 'Lote Norte',
        fincaName: 'Finca El Banano',
        lastActivity: DateTime.now().subtract(Duration(minutes: 15)),
      ),
      Valve(
        id: '2',
        name: 'Válvula Sector B2',
        type: 'aspersion',
        isOpen: false,
        flowRate: 0.0,
        pressure: 1.8,
        status: 'normal',
        loteName: 'Lote Sur',
        fincaName: 'Finca El Banano',
        lastActivity: DateTime.now().subtract(Duration(hours: 2)),
      ),
      Valve(
        id: '3',
        name: 'Válvula Sector C1',
        type: 'microaspersion',
        isOpen: true,
        flowRate: 32.8,
        pressure: 2.3,
        status: 'normal',
        loteName: 'Lote Este',
        fincaName: 'Finca El Banano',
        lastActivity: DateTime.now().subtract(Duration(minutes: 8)),
      ),
      Valve(
        id: '4',
        name: 'Válvula Principal',
        type: 'goteo',
        isOpen: false,
        flowRate: 0.0,
        pressure: 1.5,
        status: 'maintenance',
        loteName: 'Lote Oeste',
        fincaName: 'Finca El Banano',
        lastActivity: DateTime.now().subtract(Duration(days: 1)),
      ),
    ];
  }

  static Future<List<Sensor>> getSensors() async {
    await Future.delayed(Duration(milliseconds: 500));
    
    return [
      Sensor(
        id: '1',
        name: 'Sensor Temp A1',
        type: 'temperature',
        value: 26.5,
        unit: '°C',
        status: 'online',
        batteryLevel: 85,
        loteName: 'Lote Norte',
        fincaName: 'Finca El Banano',
        lastReading: DateTime.now().subtract(Duration(minutes: 2)),
      ),
      Sensor(
        id: '2',
        name: 'Sensor Humedad A1',
        type: 'humidity',
        value: 72.3,
        unit: '%',
        status: 'online',
        batteryLevel: 92,
        loteName: 'Lote Norte',
        fincaName: 'Finca El Banano',
        lastReading: DateTime.now().subtract(Duration(minutes: 2)),
      ),
      Sensor(
        id: '3',
        name: 'Sensor pH B2',
        type: 'ph',
        value: 6.8,
        unit: 'pH',
        status: 'warning',
        batteryLevel: 15,
        loteName: 'Lote Sur',
        fincaName: 'Finca El Banano',
        lastReading: DateTime.now().subtract(Duration(minutes: 5)),
      ),
      Sensor(
        id: '4',
        name: 'Sensor Flujo C1',
        type: 'flow',
        value: 32.1,
        unit: 'L/min',
        status: 'online',
        batteryLevel: 78,
        loteName: 'Lote Este',
        fincaName: 'Finca El Banano',
        lastReading: DateTime.now().subtract(Duration(minutes: 1)),
      ),
    ];
  }

  static Future<void> toggleValve(String valveId) async {
    await Future.delayed(Duration(milliseconds: 800));
    // En producción, aquí se haría la llamada a la API para cambiar el estado
    print('Toggling valve $valveId');
  }
}
