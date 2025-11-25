import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'ancient_sign_screen.dart'; // Certifique-se que este arquivo existe

class AncientEraScreen extends StatefulWidget {
  const AncientEraScreen({super.key});

  @override
  State<AncientEraScreen> createState() => _AncientEraScreenState();
}

class _AncientEraScreenState extends State<AncientEraScreen> {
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

      // 🪧 LÓGICA EXCLUSIVA DA ERA ANTIGA
      // Placa localizada na direita (> 0.65)
      if (kaiX > 0.65 && !dialogOpened) {
        _checkSignInteraction();
      }
    }
  }

  void _checkSignInteraction() {
    dialogOpened = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        // 🟤 TEMA: Antigo / Marrom
        backgroundColor: const Color(0xFF5A3A24), 
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: const BorderSide(color: Color(0xFFFFD58D), width: 2), 
        ),
        title: const Text(
          'Placa Misteriosa',
          style: TextStyle(
            color: Color(0xFFFFD58D), 
            fontWeight: FontWeight.bold,
            fontFamily: 'PressStart2P',
            fontSize: 16,
          ),
        ),
        content: const Text(
          'Um símbolo antigo brilha na pedra...\nDeseja investigar?',
          style: TextStyle(
            color: Color(0xFFFFEBC1), 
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
              'Ignorar',
              style: TextStyle(
                color: Color(0xFFFFEBC1),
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
                  builder: (context) => const AncientSignScreen(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFB347), 
              foregroundColor: const Color(0xFF3B1E08), 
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
            // Fundo Antigo
            Image.asset(
              'assets/images/era_antiga.png',
              fit: BoxFit.cover,
            ),

            // Placa de Pedra (Só existe aqui)
            Align(
              alignment: const Alignment(0.8, 0.3),
              child: GestureDetector(
                onTap: _checkSignInteraction,
                behavior: HitTestBehavior.translucent,
                child: Image.asset(
                  'assets/images/placa.png',
                  height: 150,
                ),
              ),
            ),

            // Kai
            AnimatedAlign(
              alignment: Alignment(kaiX, 0.3),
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