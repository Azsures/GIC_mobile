// Data class to hold service information.
class Service {
  final String name;
  final double price;

  Service({required this.name, required this.price});
  String displayName(){
    return name;
  }
}

class ServiceSelectionModel {
  // Simulates fetching available services from a database or configuration file.
  Future<List<Service>> getAvailableServices() async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay
    return [
      Service(name: 'Carro', price: 50.00),
      Service(name: 'Moto', price: 25.00),
      Service(name: 'Caminhonete', price: 75.00),
    ];
  }

}
