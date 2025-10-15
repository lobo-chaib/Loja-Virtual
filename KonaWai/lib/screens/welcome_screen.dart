// welcome_screen.dart

import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  final String name;

  const WelcomeScreen({super.key, this.name = "Cliente"}); // Default name if not provided

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3DADA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5DFDF),
        leading: Image.asset(
          'assets/images/logo.png',
          width: 100,
          height: 100,
        ),
        actions: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                TextButton(
                  onPressed: () {
                    // Handle logout
                    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
                  },
                  child: const Text('Logout', style: TextStyle(color: Colors.black, fontSize: 16)),
                ),
                IconButton(
                  icon: Image.asset('assets/images/carrinho.png', width: 50, height: 50),
                  onPressed: () {
                    // Cart functionality
                  },
                ),
              ],
            ),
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
            ListTile(title: const Text('Sobre Nós'), onTap: () {}),
            ListTile(
              title: const Text('Logout'),
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Olá, $name!',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'JosefinSans',
                fontSize: 50,
                color: Colors.white,
                shadows: [
                  Shadow(
                    offset: Offset(5, 5),
                    blurRadius: 5,
                    color: Color(0xFFB4B3B3),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'Bem-vindo à Loja KonaWai! Explore nossas novidades e faça sua compra.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 18,
                  color: Colors.black54,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: const Color(0xFFF5DFDF),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Loja KonaWai', style: TextStyle(fontSize: 16)),
            const Text('Endereço: Rua Caraguatatuba, nº 20'),
            const Text('CEP: 12565-258'),
            const Text('Telefone: (12) 3888-6828'),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/facebook.png', width: 30, height: 30),
                const SizedBox(width: 10),
                Image.asset('assets/images/instagram.png', width: 30, height: 30),
                const SizedBox(width: 10),
                Image.asset('assets/images/twitter.png', width: 30, height: 30),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              color: const Color(0xFFc59696),
              padding: const EdgeInsets.all(5),
              child: const Text(
                '© 2021 Loja KonaWai. Todos os direitos reservados.',
                style: TextStyle(fontSize: 12, color: Color(0xFFE0B7B5)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}