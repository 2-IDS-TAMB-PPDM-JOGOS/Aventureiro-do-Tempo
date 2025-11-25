import 'package:flutter/material.dart';
import 'ancient_era_screen.dart'; // Import da próxima tela

class PortalTransitionScreen extends StatefulWidget {
  const PortalTransitionScreen({super.key});

  @override
  State<PortalTransitionScreen> createState() => _PortalTransitionScreenState();
}

class _PortalTransitionScreenState extends State<PortalTransitionScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _kaiMovement;
  late Animation<double> _portalGlow;
  bool _showPortal = false;
  bool _showKai = true;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    );

    // Animação de Kai andando até o portal (da esquerda para o centro)
    _kaiMovement = Tween<Offset>(
      begin: const Offset(-1.2, 0.3),
      end: const Offset(0.4, 0.3),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.6, curve: Curves.easeInOut),
    ));

    // Brilho do portal
    _portalGlow = Tween<double>(begin: 0.2, end: 1.0).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.6, 1.0, curve: Curves.easeInOut),
    ));

    _controller.forward();

    // Mostra o portal um pouco depois do início
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) setState(() => _showPortal = true);
    });

    // 🚪 Quando a animação termina → transição para Era Antiga
    _controller.addStatusListener((status) async {
      if (status == AnimationStatus.completed && mounted) {
        setState(() => _showKai = false);

        // Pequena pausa antes da troca de tela
        await Future.delayed(const Duration(seconds: 1));

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const AncientEraScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Fundo do laboratório
          Image.asset(
            'assets/images/laboratorio.png',
            fit: BoxFit.cover,
          ),

          // 🌀 Portal (mantendo as mesmas coordenadas)
          if (_showPortal)
            Align(
              alignment: const Alignment(1.10, -0.38),
              child: FadeTransition(
                opacity: _portalGlow,
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.cyanAccent.withOpacity(0.8),
                        Colors.deepPurple.withOpacity(0.2),
                      ],
                      stops: const [0.2, 1.0],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.cyanAccent.withOpacity(0.8),
                        blurRadius: 30,
                        spreadRadius: 10,
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // 🧍 Kai (personagem andando até o portal)
          if (_showKai)
            SlideTransition(
              position: _kaiMovement,
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 250),
                  child: Image.asset(
                    'assets/images/aventureiro.png',
                    height: 220,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
