import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:game/present_era_game_screen.dart';

class PresentEraScreen extends StatefulWidget {
  const PresentEraScreen({super.key});

  @override
  State<PresentEraScreen> createState() => _PresentEraScreenState();
}

class _PresentEraScreenState extends State<PresentEraScreen> {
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

      // 🏭 LÓGICA EXCLUSIVA DA ERA PRESENTE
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
        // 🔵 TEMA: Industrial / Metal
        backgroundColor: const Color(0xFF1B263B), 
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: const BorderSide(
            color: Color(0xFF778DA9), 
            width: 2,
          ),
        ),
        title: const Text(
          'Placa de Metal',
          style: TextStyle(
            color: Color(0xFFE0E1DD), 
            fontWeight: FontWeight.bold,
            fontFamily: 'PressStart2P',
            fontSize: 16,
          ),
        ),
        content: const Text(
          'Uma placa de metal exibe informações sobre a Era Presente.\nDeseja investigar?',
          style: TextStyle(
            color: Color(0xFFE0E1DD),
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
                color: Color(0xFFE0E1DD),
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
                MaterialPageRoute(builder: (_) => const PresentEraGameScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF415A77), 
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
            // Fundo Presente
            Image.asset(
              'assets/images/era_presente.png',
              fit: BoxFit.cover,
            ),

            // Placa de Metal (Só existe aqui)
            Align(
              alignment: const Alignment(0.8, 0.65),
              child: GestureDetector(
                onTap: _showInfoDialog,
                behavior: HitTestBehavior.translucent,
                child: Image.asset(
                  'assets/images/placa_presente.png', 
                  height: 200, 
                ),
              ),
            ),

            // Kai
            AnimatedAlign(
              alignment: Alignment(kaiX, 0.75),
              duration: const Duration(milliseconds: 120),
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..scale(facingRight ? 1.0 : -1.0, 1.0, 1.0),
                child: Image.asset(
                  'assets/images/aventureiro.png',
                  height: 200,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}