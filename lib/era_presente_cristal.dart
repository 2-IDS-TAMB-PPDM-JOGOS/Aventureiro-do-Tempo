import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:game/era_futura_screen.dart'; 

class EraPresenteCristalScreen extends StatefulWidget {
  const EraPresenteCristalScreen({super.key});

  @override
  State<EraPresenteCristalScreen> createState() => _EraPresenteCristalScreenState();
}

class _EraPresenteCristalScreenState extends State<EraPresenteCristalScreen>
    with SingleTickerProviderStateMixin {
  double kaiX = 0.6; 
  bool facingRight = false;
  late AnimationController _portalController;
  late Animation<Color?> _portalGlow;
  bool portalReached = false;

  @override
  void initState() {
    super.initState();
    _portalController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _portalGlow = ColorTween(
      begin: Colors.blueAccent.withOpacity(0.5),
      end: Colors.cyanAccent.withOpacity(0.9),
    ).animate(_portalController);
  }

  void _onKey(RawKeyEvent event) {
    if (portalReached) return;

    if (event is RawKeyDownEvent) {
      setState(() {
        if (event.logicalKey.keyLabel == 'Arrow Right') {
          kaiX += 0.05;
          facingRight = false;
        } else if (event.logicalKey.keyLabel == 'Arrow Left') {
          kaiX -= 0.05;
          facingRight = true;
        }
        kaiX = kaiX.clamp(-1.0, 1.0);
      });

      // 🚪 ÚNICA INTERAÇÃO: Portal na esquerda
      if (kaiX < -0.75) {
        _teleportToNext();
      }
      
      // 🚫 NENHUMA verificação de placa aqui.
    }
  }

  Future<void> _teleportToNext() async {
    setState(() => portalReached = true);
    _portalController.stop();
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const FutureEraScreen()),
      );
    }
  }

  @override
  void dispose() {
    _portalController.dispose();
    super.dispose();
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
            // Fundo
            Image.asset('assets/images/era_presente.png', fit: BoxFit.cover),
            
            // Portal (Esquerda)
            AnimatedBuilder(
              animation: _portalController,
              builder: (context, child) {
                return Align(
                  alignment: const Alignment(-1.4, 0.7),
                  child: Container(
                    width: 240,
                    height: 210,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          _portalGlow.value ?? const Color.fromARGB(255, 29, 147, 243),
                          const Color.fromARGB(32, 25, 76, 185),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: (_portalGlow.value ?? Colors.cyanAccent).withOpacity(0.6),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            
            // Kai
            AnimatedAlign(
              alignment: Alignment(kaiX, 0.75),
              duration: const Duration(milliseconds: 120),
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()..scale(facingRight ? 1.0 : -1.0, 1.0, 1.0),
                child: Image.asset('assets/images/aventureiro_azul.png', height: 180, fit: BoxFit.contain),
              ),
            ),
          ],
        ),
      ),
    );
  }
}