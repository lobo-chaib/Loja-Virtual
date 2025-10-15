import 'package:flutter/material.dart';

class ProdutosScreen extends StatelessWidget {
  // Dados dos produtos movidos para fora do método build para melhor organização
  final List<Map<String, String>> biquinis = [
    {'name': 'Biquíni Azul', 'price': 'R\$ 236,00', 'image': 'assets/images/biquini1.jpg'},
    {'name': 'Biquíni Verde', 'price': 'R\$ 199,90', 'image': 'assets/images/biquini2.jpg'},
    // Adicione mais biquínis aqui
  ];

  final List<Map<String, String>> saidasDePraia = [
    {'name': 'Saída Verde', 'price': 'R\$ 120,00', 'image': 'assets/images/saida1.jpg'},
    {'name': 'Saída Azul', 'price': 'R\$ 150,00', 'image': 'assets/images/saida2.jpg'},
    // Adicione mais saídas de praia aqui
  ];

  ProdutosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3DADA), // Cor de fundo para combinar
      appBar: AppBar(
        title: const Text('Produtos'),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/images/logo.png'),
        ),
        actions: [
          IconButton(
            icon: Image.asset('assets/images/carrinho.png', width: 50, height: 50),
            onPressed: () {
              // TODO: Implementar funcionalidade do carrinho
            },
          ),
        ],
      ),
      // Drawer (menu lateral) implementado para navegação
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFFF5DFDF)),
              child: Text('Menu', style: TextStyle(fontSize: 24, fontFamily: 'JosefinSans')),
            ),
            ListTile(
              title: const Text('Home', style: TextStyle(fontSize: 18)),
              onTap: () => Navigator.pushNamed(context, '/'),
            ),
            ListTile(
              title: const Text('Produtos', style: TextStyle(fontSize: 18)),
              onTap: () => Navigator.pop(context), // Fecha o drawer se já estiver na tela
            ),
            ListTile(
              title: const Text('Sobre Nós', style: TextStyle(fontSize: 18)),
              onTap: () {
                // TODO: Criar e navegar para a tela Sobre Nós
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildSection(context, 'Biquínis', biquinis),
            _buildSection(context, 'Saída de Praia', saidasDePraia),
            // Adicione outras seções como Acessórios, Cangas, etc.
          ],
        ),
      ),
    );
  }

  // Widget para construir cada seção de produtos
  Widget _buildSection(BuildContext context, String title, List<Map<String, String>> items) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            title,
            style: const TextStyle(fontFamily: 'JosefinSans', fontSize: 28, color: Color(0xFFc59696)),
          ),
        ),
        // Uso do GridView.builder para melhor performance
        GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,       // 2 colunas
            crossAxisSpacing: 10,    // Espaçamento horizontal
            mainAxisSpacing: 10,     // Espaçamento vertical
            childAspectRatio: 0.75,  // Proporção dos itens
          ),
          itemCount: items.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(10),
          itemBuilder: (context, index) {
            final item = items[index];
            return GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => _buildProductDialog(context, item['name']!, item['image']!, item['price']!),
                );
              },
              // Uso do Card para um visual mais limpo e com elevação
              child: Card(
                elevation: 5,
                shadowColor: const Color(0xFFB4B3B3),
                clipBehavior: Clip.antiAlias, // Garante que a imagem respeite as bordas arredondadas
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Expanded garante que a imagem ocupe o espaço disponível
                    Expanded(
                      child: Image.asset(
                        item['image']!,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Text(item['name']!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 5),
                          Text(item['price']!, style: const TextStyle(color: Color(0xFF69B486), fontSize: 16)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // Dialog de produto implementado
  Widget _buildProductDialog(BuildContext context, String title, String imagePath, String price) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(imagePath, width: 200, height: 200, fit: BoxFit.contain),
            const SizedBox(height: 15),
            Text(title, style: const TextStyle(fontSize: 24, fontFamily: 'JosefinSans')),
            const SizedBox(height: 10),
            Text(price, style: const TextStyle(color: Color(0xFF69B486), fontSize: 18)),
            const SizedBox(height: 10),
            DropdownButton<String>(
              items: ['P', 'M', 'G', 'GG'].map((size) => DropdownMenuItem(value: size, child: Text(size))).toList(),
              onChanged: (value) {},
              hint: const Text('Tamanho'),
            ),
            const SizedBox(height: 10),
            const TextField(
              decoration: InputDecoration(labelText: 'Quantidade'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Adicionar ao Carrinho'),
            ),
          ],
        ),
      ),
    );
  }
}