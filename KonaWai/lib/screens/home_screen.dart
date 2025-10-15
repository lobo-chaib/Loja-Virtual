import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'welcome_gestores_screen.dart';
import 'welcome_entregadores_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final SupabaseClient _supabase = Supabase.instance.client;
  bool _showLoginModal = false;
  String _loginError = '';
  final TextEditingController _loginController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5DFDF),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Navigation Bar
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Container(
                    color: const Color(0xFFF5DFDF),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset('assets/images/logo.png', height: 60),
                        Row(
                          children: [
                            _NavButton(label: 'Home', onTap: () {}),
                            const SizedBox(width: 12),
                            _NavButton(label: 'Produtos', onTap: () {}),
                            const SizedBox(width: 12),
                            _NavButton(label: 'Sobre Nós', onTap: () {}),
                            const SizedBox(width: 12),
                            _NavButton(
                              label: 'Login',
                              onTap: () => setState(() => _showLoginModal = true),
                              highlight: true,
                            ),
                          ],
                        ),
                        IconButton(
                          icon: const Icon(Icons.shopping_cart_outlined, size: 32, color: Color(0xFFc59696)),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Categories Title
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 0),
                  child: Center(
                    child: Text(
                      'Categorias',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFc59696),
                        shadows: [Shadow(offset: Offset(2, 2), blurRadius: 4, color: Colors.black12)],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Categories Cards
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _CategoryCard(
                          image: 'assets/images/bikini1.jpg',
                          label: 'Biquínis',
                          onTap: () {},
                        ),
                        const SizedBox(width: 16),
                        _CategoryCard(
                          image: 'assets/images/saida1.jpg',
                          label: 'Saída de Praia',
                          onTap: () {},
                        ),
                        const SizedBox(width: 16),
                        _CategoryCard(
                          image: 'assets/images/chapeu.jpeg',
                          label: 'Acessórios',
                          onTap: () {},
                        ),
                        const SizedBox(width: 16),
                        _CategoryCard(
                          image: 'assets/images/canga1.jpg',
                          label: 'Cangas',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                // Novidades Title
                const Center(
                  child: Text(
                    'Novidades',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFc59696),
                      shadows: [Shadow(offset: Offset(2, 2), blurRadius: 4, color: Colors.black12)],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Novidades Cards (real images)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      _ProductCard(image: 'assets/images/bikini2.jpg', label: 'Biquíni Verde'),
                      _ProductCard(image: 'assets/images/bikini3.jpg', label: 'Biquíni Branco'),
                      _ProductCard(image: 'assets/images/bikini4.jpg', label: 'Biquíni Preto'),
                      _ProductCard(image: 'assets/images/bikini5.jpg', label: 'Biquíni Crochê'),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
          if (_showLoginModal) _buildLoginModal(context),
        ],
      ),
    );
  }

  Widget _buildLoginModal(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _showLoginModal = false),
      child: Container(
        color: Colors.black.withOpacity(0.7),
        child: Center(
          child: GestureDetector(
            onTap: () {},
            child: Container(
              width: 350,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () => setState(() => _showLoginModal = false),
                        child: const Icon(Icons.close, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text('Login', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _loginController,
                    decoration: const InputDecoration(labelText: 'Login'),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Senha'),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _handleLogin,
                    child: const Text('Entrar'),
                  ),
                  if (_loginError.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(_loginError, style: const TextStyle(color: Colors.red)),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleLogin() async {
    final login = _loginController.text.trim();
    final senha = _passwordController.text.trim();
    if (login.isEmpty || senha.isEmpty) {
      setState(() => _loginError = 'Preencha login e senha.');
      return;
    }
    try {
      // Try gestores table first
      final gestor = await _supabase
          .from('gestores')
          .select('nome')
          .eq('login', login)
          .eq('senha', senha)
          .maybeSingle();
      if (gestor != null) {
        setState(() {
          _showLoginModal = false;
          _loginError = '';
        });
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => WelcomeGestoresScreen(name: gestor['nome'] ?? ''),
          ),
        );
        return;
      }
      // Try entregadores table
      final entregador = await _supabase
          .from('entregadores')
          .select('nome')
          .eq('login', login)
          .eq('senha', senha)
          .maybeSingle();
      if (entregador != null) {
        setState(() {
          _showLoginModal = false;
          _loginError = '';
        });
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => WelcomeEntregadoresScreen(name: entregador['nome'] ?? ''),
          ),
        );
        return;
      }
      setState(() => _loginError = 'Login ou senha inválidos.');
    } catch (e) {
      setState(() => _loginError = 'Erro: ${e.toString()}');
    }
  }
}

class _NavButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool highlight;
  const _NavButton({required this.label, required this.onTap, this.highlight = false});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: highlight ? const Color(0xFFc59696) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: highlight ? Colors.white : const Color(0xFFc59696),
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String image;
  final String label;
  final VoidCallback onTap;
  const _CategoryCard({required this.image, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.asset(
                image,
                height: 140,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFF5DFDF),
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
              ),
              child: Center(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFc59696),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Update _ProductCard to accept image and label
class _ProductCard extends StatelessWidget {
  final String image;
  final String label;
  const _ProductCard({this.image = '', this.label = 'Produto'});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 100,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              color: Colors.grey[200],
            ),
            child: image.isNotEmpty
                ? ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.asset(
                      image,
                      height: 100,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  )
                : const Icon(Icons.image, size: 60, color: Color(0xFFc59696)),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFF5DFDF),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
            ),
            child: Center(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFc59696),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}