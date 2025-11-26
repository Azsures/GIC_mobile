import 'package:flutter/material.dart';
import '../Controllers/sales_controller.dart';

class SaleScreen extends StatefulWidget{
  const SaleScreen({super.key});

  @override
  State<SaleScreen> createState() => _SaleScreenState();

}

class _SaleScreenState extends State<SaleScreen>{
  late final SalesController _controller;

  @override
  void initState(){
    super.initState();
    _controller = SalesController();
    _controller.init(); // Initialize controller and fetch data
  }
  @override
  void dispose(){
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrar vendas'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded (
                // AnimatedBuilder will rebuild its child whenever the controller calls notifyListeners()
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    if (_controller.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (_controller.AllServices.isEmpty) {
                      return const Center(child: Text('Nenhum serviço cadastrado.\nCadastre serviços nas configurações.',textAlign: TextAlign.center));
                    }
                    // Using ListView.builder is efficient for long lists
                    return ListView.builder(
                      itemCount: _controller.AllServices.length,
                      itemBuilder: (context, index) {
                        final service = _controller.AllServices[index];
                        return _PaymentButton(
                          icon: Icons.shopping_cart,
                          label: service.name,
                          onTap: () {
                            //TODO: Função de registro de venda
                          }
                        );
                      }
                    );
                  },
                ),
              ),
            ]
          )
      ),
    );
  }
}

class _PaymentButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _PaymentButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color iconColor = isDarkMode ? Colors.cyan : Colors.blueAccent;

    return Padding( // Added Padding for better visual separation between buttons
      padding: const EdgeInsets.only(bottom: 12.0),
      child: SizedBox(
        // This is the key change: forcing the button to take the full width
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Keep column size minimal
            children: <Widget>[
              Icon(icon, color: iconColor, size: 24), // Added the icon here
              const SizedBox(height: 8),
              Text(label, style: TextStyle(fontSize: 16, color: iconColor)), // Use the label for the main text
            ],
          ),
        ),
      ),
    );
  }
}