import 'package:flutter/material.dart';
import 'package:game/story_screen.dart'; 
import 'package:game/main.dart';

class LaboratorioFinalScreen extends StatefulWidget {
  const LaboratorioFinalScreen({super.key});

  @override
  State<LaboratorioFinalScreen> createState() => _LaboratorioFinalScreenState();
}

class _LaboratorioFinalScreenState extends State<LaboratorioFinalScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Alignment> _kaiAlignment;
  late Animation<double> _kaiOpacity;
  late Animation<double> _portalOpacity;

  bool _showVictoryDialog = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    );

   
    _kaiAlignment = AlignmentTween(
      begin: const Alignment(0.9, -0.35), 
      end: const Alignment(-0.2, 0.75), 
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.1, 1.0, curve: Curves.easeOutQuad),
    ));

    _kaiOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.4, curve: Curves.easeIn),
      ),
    );

    _portalOpacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.7, 1.0, curve: Curves.easeOut),
      ),
    );

    _controller.forward();

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _showVictoryDialog = true;
        });
        _showFinalDialog();
      }
    });
  }

  void _showFinalDialog() {
    showDialog(
      context: context,
      barrierDismissible: false, 
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A0B2E),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: const BorderSide(color: Color(0xFF00F0FF), width: 2)),
        title: const Text(
          'Missão Cumprida!',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF00F0FF),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        content: const Text(
          'Você recuperou o Cristal e retornou ao laboratório com segurança.\n\nO fluxo temporal foi restaurado!',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                onPressed: () {
                  // pushAndRemoveUntil remove todo o histórico e volta para o início limpo
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const StartScreen()), 
                    (Route<dynamic> route) => false,
                  );
                },
                child: const Text(
                  'Sair',
                  style: TextStyle(
                    color: Color(0xFF9E00FF), 
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const StoryScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF9E00FF),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                child: const Text('Jogar Novamente'),
              ),
            ],
          ),
        ],
      ),
    );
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
          Image.asset(
            'assets/images/laboratorio.png',
            fit: BoxFit.cover,
          ),

          FadeTransition(
            opacity: _portalOpacity,
            child: Align(
              alignment: const Alignment(1.10, -0.38),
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

          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Align(
                alignment: _kaiAlignment.value,
                child: FadeTransition(
                  opacity: _kaiOpacity,
                  child: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()..scale(-1.0, 1.0, 1.0),
                    child: Image.asset(
                      'assets/images/aventureiro.png',
                      height: 220,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}