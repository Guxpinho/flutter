import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SupermarketScreen(), // Inicia na Tela 1
    );
  }
}

// ==========================================
// TELA 1: LISTA DE PRODUTOS (LOJA)
// ==========================================
class SupermarketScreen extends StatefulWidget {
  const SupermarketScreen({super.key});

  @override
  State<SupermarketScreen> createState() => _SupermarketScreenState();
}

class _SupermarketScreenState extends State<SupermarketScreen> {
  // Lista de produtos do mercado
  final List<Map<String, dynamic>> _products = [
    {'name': 'Alface ', 'price': 3.50},
    {'name': 'Arroz 5kg ', 'price': 25.00},
    {'name': 'Frango 1kg ', 'price': 18.90},
    {'name': 'Leite 1L ', 'price': 5.20},
    {'name': 'Maçã 1kg ', 'price': 8.50},
  ];

  final List<Map<String, dynamic>> _cart = [];
  // Lista do carrinho (inicialmente vazia)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Supermercado'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          // Ícone no topo para ir para o Carrinho
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () async {
              // Navega para a TELA 2 (Carrinho)
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CartScreen(cart: _cart),
                ),
              );
              // Quando voltar da Tela 2, atualiza a Tela 1
              setState(() {});
            },
          ),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Produtos Disponíveis:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _products.length,
              itemBuilder: (context, index) {
                final product = _products[index];
                return ListTile(
                  title: Text(product['name']),
                  subtitle: Text('R\$ ${product['price'].toStringAsFixed(2)}'),
                  trailing: const Icon(Icons.add_circle, color: Colors.green),
                  onTap: () {
                    // Adiciona ao carrinho
                    setState(() {
                      _cart.add(product);
                    });

                    // Mostra um aviso rápido na tela
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${product['name']} adicionado!'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      // Botão Flutuante (FAB) também leva para a Tela 2
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.shopping_basket),
        label: Text('Ver Carrinho (${_cart.length})'),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CartScreen(cart: _cart)),
          );
          setState(() {});
        },
      ),
    );
  }
}

//segunda tela
class CartScreen extends StatefulWidget {
  final List<Map<String, dynamic>> cart;

  const CartScreen({super.key, required this.cart});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double get _totalPrice {
    return widget.cart.fold(
      0.0,
      (sum, item) => sum + (item['price'] as double),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Seu Carrinho'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Card com o Valor Total
          Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.all(16), // Espaçamento externo
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green.shade200),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total a Pagar:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  'R\$ ${_totalPrice.toStringAsFixed(2)}', // o totalPrice é calculado dinamicamente
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),

          // Lista de itens selecionados
          Expanded(
            child: widget.cart.isEmpty
                ? const Center(
                    child: Text(
                      'Seu carrinho está vazio 🛒',
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    // Lista de itens do carrinho
                    itemCount: widget.cart.length,
                    itemBuilder: (context, index) {
                      final item = widget.cart[index];
                      return ListTile(
                        title: Text(item['name']),
                        subtitle: Text(
                          'R\$ ${item['price'].toStringAsFixed(2)}', // Mostra o preço do item
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            // Remove do carrinho
                            setState(() {
                              widget.cart.removeAt(index);
                            });
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
