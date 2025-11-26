import 'package:flutter/material.dart';

import '../Models/sale_model.dart';
import '../Models/service_model.dart';
import '../Models/register_client_model.dart';

class SalesController with ChangeNotifier {
  Service selectedServiceLocal = Service(name: 'any', price: 0);
  Client? client;
  bool isLoading = true;
  List<Service> AllServices = [];
  final _model = SalesItensModel();

  Service? get selectedService => selectedServiceLocal;
  Client? get selectedClient => client;

  void init() {
    // Fetch the initial data
    _model.getServices().then((services) {
      AllServices = services;
      isLoading = false;
      notifyListeners(); // Notify the view to rebuild
    });
  }

  void selectService(Service service) {
    selectedServiceLocal = service;
    notifyListeners(); // Notifies listening widgets to rebuild
  }

  void _processSale(BuildContext context, String paymentMethod) {
    if (client == null ) {
      // Basic validation
      _showSnackBar(context, 'Por favor, preencha o cliente e o serviço.');
      return;
    }
    var clientName = client!.name;

    final newSale = Sale(
      clientName: clientName,
      service: selectedServiceLocal,
      paymentMethod: paymentMethod,
      timestamp: DateTime.now(),
    );

    // In a real app, you would save this to a database.
    // For this example, we'll print to the console and show a success message.
    debugPrint(newSale.toString());

    _showSnackBar(context, 'Venda registrada com sucesso!');
    //_resetState();
    Navigator.pop(context); // Go back to the home screen
  }
  void _showSnackBar(BuildContext context, String message) {
    final snackBar = SnackBar(content: Text(message));
    
    ScaffoldMessenger.of(context).showSnackBar(snackBar);    
  }
}