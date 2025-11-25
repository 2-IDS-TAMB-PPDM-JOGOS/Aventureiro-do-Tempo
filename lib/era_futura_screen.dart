import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:game/era_futura_game.dart'; 

class FutureEraScreen extends StatefulWidget {
  const FutureEraScreen({super.key});

  @override
  State<FutureEraScreen> createState() => _FutureEraScreenState();
}

class _FutureEraScreenState extends State<FutureEraScreen> {
  double kaiX = -0.8; 
  bool facingRight = true;
  bool dialogOpened = false;

  void _onKey(RawKeyEvent event) {
    if (event is RawKeyDownEvent) {
      setState(() {
        if (event.logicalKey.keyLabel == 'Arrow Right') {
          kaiX += 0.05;
          facingRight = true;
        } else if (event.logicalKey.keyLabel == 'Arrow Left') {
          kaiX -= 0.05;
          facingRight = false;
        }
        kaiX = kaiX.clamp(-1.0, 1.0);
      });

      // 🛸 LÓGICA EXCLUSIVA DA ERA FUTURA
      if (kaiX > 0.65 && !dialogOpened) {
        _showInfoDialog();
      }
    }
  }

  void _showInfoDialog() {
    dialogOpened = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        // 🟣 TEMA: Futurista / Cyberpunk
        backgroundColor: const Color(0xFF1A0B2E), 
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: const BorderSide(
            color: Color(0xFF00F0FF), 
            width: 2,
          ),
        ),
        title: const Text(
          'Placa Holográfica',
          style: TextStyle(
            color: Color(0xFF00F0FF), 
            fontWeight: FontWeight.bold,
            fontFamily: 'PressStart2P',
            fontSize: 16,
          ),
        ),
        content: const Text(
          'Uma placa holográfica exibe informações sobre a Era Futura.\nDeseja investigar?',
          style: TextStyle(
            color: Color(0xFFE0F7FA), 
            fontSize: 14,
            height: 1.4,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Future.delayed(const Duration(milliseconds: 500), () {
                 if (mounted) setState(() => dialogOpened = false);
              });
            },
            child: const Text(
              'Fechar',
              style: TextStyle(
                color: Color(0xFF00F0FF),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              dialogOpened = false;

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FutureEraGameScreen(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFC700FF), 
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 3,
            ),
            child: const Text('Investigar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RawKeyboardListener(
        autofocus: true,
        focusNode: FocusNode(),
        onKey: _onKey,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Fundo Futuro
            Image.asset(
              'assets/images/era_futuro.png',
              fit: BoxFit.cover,
            ),

            // Placa Holográfica (Só existe aqui)
            Align(
              alignment: const Alignment(0.8, 0.6),
              child: GestureDetector(
                onTap: _showInfoDialog,
                behavior: HitTestBehavior.translucent,
                child: Image.asset(
                  'assets/images/placa_futuro.png',
                  height: 170,
                ),
              ),
            ),

            // Kai
            AnimatedAlign(
              alignment: Alignment(kaiX, 0.6),
              duration: const Duration(milliseconds: 120),
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..scale(facingRight ? 1.0 : -1.0, 1.0, 1.0),
                child: Image.asset(
                  'assets/images/aventureiro.png',
                  height: 200,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}