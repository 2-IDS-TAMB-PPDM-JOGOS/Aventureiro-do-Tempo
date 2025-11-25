import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

// Ajuste o caminho do import conforme a sua estrutura de pastas
import 'package:game/era_presente_cristal.dart';

class PresentEraGameScreen extends StatefulWidget {
  const PresentEraGameScreen({super.key});

  @override
  State<PresentEraGameScreen> createState() => _PresentEraGameScreenState();
}

class _PresentEraGameScreenState extends State<PresentEraGameScreen> {
  bool showWinMessage = false;

  void _onGameWin() {
    setState(() {
      showWinMessage = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA7C7DD),
      body: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Desafio da Era Presente',
                    style: TextStyle(
                      color: Color(0xFF2E3A47),
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'O fluxo temporal moderno está em colapso.\n'
                    'Resolva o enigma tecnológico e restaure o Núcleo Digital!',
                    style: TextStyle(
                      color: Color(0xFF5C6A7A),
                      fontSize: 17,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 40),

                  // 🎮 Área do jogo
                  Container(
                    width: 420,
                    height: 360,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD7E3EE),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: const Color(0xFF2E3A47),
                        width: 4,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 10,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: MemoryGamePresent(onWin: _onGameWin),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 🔙 Botão voltar
          Positioned(
            bottom: 25,
            left: 25,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9BAEC4),
                foregroundColor: const Color(0xFF2E3A47),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 5,
              ),
              child: const Text(
                'Voltar',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // 🎉 Tela de Vitória
          if (showWinMessage)
            Container(
              color: Colors.black.withOpacity(0.55),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD7E3EE),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: const Color(0xFF2E3A47),
                      width: 4,
                    ),
                  ),
                  width: 320,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Fluxo Restaurado!',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2E3A47),
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        'O Cristal da Era Presente foi capturado!',
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFF5C6A7A),
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 25),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Voltar — fecha overlay e volta para a tela anterior (PresentEraScreen)
                          ElevatedButton(
                            onPressed: () {
                              setState(() => showWinMessage = false);
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF9BAEC4),
                              foregroundColor: const Color(0xFF2E3A47),
                              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Voltar',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(width: 16),

                          // Continuar — envia para EraPresenteCristalScreen
                          ElevatedButton(
                            onPressed: () {
                              if (!mounted) return;
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const EraPresenteCristalScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2E3A47),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Continuar',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// 🎮 Jogo da Memória — Era Presente
class MemoryGamePresent extends StatefulWidget {
  final VoidCallback onWin;

  const MemoryGamePresent({super.key, required this.onWin});

  @override
  State<MemoryGamePresent> createState() => _MemoryGamePresentState();
}

class _MemoryGamePresentState extends State<MemoryGamePresent> {
  final List<String> _elements = [
    '🏭',
    '💻',
    '📱',
    '🛜',
    '🎮',
    '🎧',
  ];

  late List<_CardPresent> _cards;

  _CardPresent? _first;
  _CardPresent? _second;

  bool _waiting = false;
  int _matches = 0;

  @override
  void initState() {
    super.initState();
    _newGame();
  }

  void _newGame() {
    final items = List<String>.from(_elements)..addAll(_elements);
    items.shuffle(Random());

    _cards = items.map((e) => _CardPresent(content: e)).toList();
    _first = null;
    _second = null;
    _waiting = false;
    _matches = 0;
    setState(() {});
  }

  void _onTap(int index) async {
    if (_waiting) return;

    final card = _cards[index];
    if (card.revealed || card.matched) return;

    setState(() => card.revealed = true);

    if (_first == null) {
      _first = card;
      return;
    }

    _second = card;

    if (_first!.content == _second!.content) {
      setState(() {
        _first!.matched = true;
        _second!.matched = true;
        _matches++;
      });

      _first = null;
      _second = null;

      if (_matches == _elements.length) {
        widget.onWin();
      }
    } else {
      _waiting = true;

      await Future.delayed(const Duration(milliseconds: 700));
      setState(() {
        _first!.revealed = false;
        _second!.revealed = false;
        _first = null;
        _second = null;
        _waiting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    const int columns = 4;

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _cards.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
      ),
      itemBuilder: (context, index) {
        final card = _cards[index];

        return GestureDetector(
          onTap: () => _onTap(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            decoration: BoxDecoration(
              color: card.matched
                  ? const Color(0xFF5C6A7A)
                  : (card.revealed
                      ? const Color(0xFF9BAEC4)
                      : const Color(0xFF2E3A47)),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFFD7E3EE),
                width: 2,
              ),
            ),
            child: Center(
              child: Text(
                card.revealed || card.matched ? card.content : '',
                style: const TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CardPresent {
  final String content;
  bool revealed;
  bool matched;

  _CardPresent({
    required this.content,
    this.revealed = false,
    this.matched = false,
  });
}
