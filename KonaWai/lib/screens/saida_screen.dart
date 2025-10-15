// saida_screen.dart

import 'package:flutter/material.dart';

class SaidaScreen extends StatelessWidget {
  const SaidaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Data extracted from saida.html
    final List<Map<String, String>> saidasDePraia = [
      {'name': 'Saída verde', 'price': 'R\$ 120,00', 'image': 'assets/images/saida1.jpg'},
      {'name': 'Saída azul', 'price': 'R\$ 150,00', 'image': 'assets/images/saida2.jpg'},
      {'name': 'Saída preta', 'price': 'R\$ 230,00', 'image': 'assets/images/saida3.jpg'},
      {'name': 'Saída preta', 'price': 'R\$ 100,00', 'image': 'assets/images/saida4.jpg'},
      {'name': 'Saída cinza', 'price': 'R\$ 200,00', 'image': 'assets/images/saida5.jpg'},
      {'name': 'Saída branca', 'price': 'R\$ 200,00', 'image': 'assets/images/saida6.jpg'},
      {'name': 'Saída azul', 'price': 'R\$ 220,00', 'image': 'assets/images/saida7.jpg'},
      {'name': 'Saída verde', 'price': 'R\$ 130,00', 'image': 'assets/images/saida8.jpg'},
      {'name': 'Saída beje', 'price': 'R\$ 190,99', 'image': 'assets/images/saida10.jpg'},
      {'name': 'Saída branca', 'price': 'R\$ 179,00', 'image': 'assets/images/saida12.jpg'},
      {'name': 'Saída florada', 'price': 'R\$ 140,00', 'image': 'assets/images/saida23.jpg'},
      {'name': 'Saída preta', 'price': 'R\$ 125,00', 'image': 'assets/images/saida14.jpg'},
      {'name': 'Saída branca', 'price': 'R\$ 140,00', 'image': 'assets/images/saida15.jpg'},
      {'name': 'Saída verde', 'price': 'R\$ 155,99', 'image': 'assets/images/saida16.jpg'},
      {'name': 'Saída branca', 'price': 'R\$ 159,00', 'image': 'assets/images/saida17.jpg'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saídas de Praia'),
        leading: Image.asset('assets/images/logo.png', width: 100, height: 100),
        actions: [
          IconButton(
            icon: Image.asset('assets/images/carrinho.png', width: 50, height: 50),
            onPressed: () {},
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFFF5DFDF)),
              child: Text('Menu', style: TextStyle(fontSize: 24, fontFamily: 'JosefinSans')),
            ),
            ListTile(title: const Text('Home'), onTap: () => Navigator.pushNamed(context, '/')),
            ListTile(title: const Text('Produtos'), onTap: () => Navigator.pushNamed(context, '/produtos')),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: _buildSection(context, 'Saídas de Praia', saidasDePraia),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Map<String, String>> items) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Text(title, style: const TextStyle(fontFamily: 'JosefinSans', fontSize: 28)),
        ),
        GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 0.7,
          ),
          itemCount: items.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          itemBuilder: (context, index) {
            final item = items[index];
            return GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => _buildProductDialog(context, item['name']!, item['image']!, item['price']!),
                );
              },
              child: Card(
                elevation: 5,
                shadowColor: const Color(0xFFB4B3B3),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Image.asset(item['image']!, fit: BoxFit.cover),
                      ),
                      const SizedBox(height: 15),
                      Text(item['name']!, style: const TextStyle(fontSize: 16)),
                      Text(item['price']!, style: const TextStyle(color: Color(0xFF69B486), fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildProductDialog(BuildContext context, String title, String imagePath, String price) {
    return Dialog(
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(imagePath, width: 200, height: 200),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 5),
            const Text('Descrição do Produto'),
            const SizedBox(height: 5),
            Text(price, style: const TextStyle(color: Color(0xFF69B486), fontSize: 18)),
            const SizedBox(height: 10),
            DropdownButton<String>(
              items: ['P', 'M', 'G', 'GG'].map((size) => DropdownMenuItem(value: size, child: Text(size))).toList(),
              onChanged: (value) {},
              hint: const Text('Tamanho'),
            ),
            const SizedBox(height: 10),
            const TextField(
              decoration: InputDecoration(labelText: 'Quantidade', border: OutlineInputBorder()),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Adicionar ao Carrinho'),
            ),
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Text('×', style: TextStyle(fontSize: 28, color: Colors.grey)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}