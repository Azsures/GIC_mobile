import 'service_model.dart';

class Sale {
  final String clientName;
  final Service service;
  final String paymentMethod;
  final DateTime timestamp;

  Sale({
    required this.clientName,
    required this.service,
    required this.paymentMethod,
    required this.timestamp,
  });

  // A helper method to easily print the sale details.
  @override
  String toString() {
    return 'Venda Realizada:\n'
        'Cliente: $clientName\n'
        'Serviço: ${service.displayName}\n'
        'Pagamento: $paymentMethod\n'
        'Horário: $timestamp';
  }
}
class SalesItensModel {
  Future<List<Service>> getServices () async {
    await Future.delayed(const Duration(milliseconds: 800));

    // Return a hardcoded list of clients for demonstration purposes.
    return [
      Service(name: 'Lavagem de carro', price: 100.0),
      Service(name: 'Lavagem de moto', price: 50.0),
      Service(name: 'Higienização completa', price: 200.0),
    ];
  }
}