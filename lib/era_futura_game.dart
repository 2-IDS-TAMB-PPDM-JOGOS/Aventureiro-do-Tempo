import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

// ⚠️ Certifique-se de que o arquivo 'era_futuro_cristal.dart' existe na pasta
import 'package:game/era_futuro_cristal.dart';

class FutureEraGameScreen extends StatefulWidget {
  const FutureEraGameScreen({super.key});

  @override
  State<FutureEraGameScreen> createState() => _FutureEraGameScreenState();
}

class _FutureEraGameScreenState extends State<FutureEraGameScreen> {
  bool showWinMessage = false;

  final Color _bgDark = const Color(0xFF1A0B2E);       // Fundo Roxo Escuro
  final Color _neonCyan = const Color(0xFF00F0FF);     // Ciano Neon (Bordas/Texto)
  final Color _neonPurple = const Color(0xFF9E00FF);   // Roxo Vibrante (Cartas/Botões)
  final Color _neonPink = const Color(0xFF9E00FF);     // Rosa/Magenta (Destaques - Corrigido para rosa original)
  final Color _textWhite = const Color(0xFFE0F7FA);    // Texto Claro

  void _onGameWin() {
    setState(() {
      showWinMessage = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDark, // Fundo da imagem cyberpunk
      body: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Desafio da Era Futura',
                    style: TextStyle(
                      color: _neonCyan,
                      fontSize: 22, 
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                      fontFamily: 'PressStart2P', 
                      shadows: [
                        Shadow(color: _neonCyan.withOpacity(0.7), blurRadius: 10)
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 20),

                  Text(
                    'A rede neural do futuro foi hackeada.\n'
                    'Decodifique os hologramas para reiniciar o Sistema!\n'
                    'E recupere o Cristal da Era Futura.', // Texto corrigido
                    style: TextStyle(
                      color: _textWhite,
                      fontSize: 16,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 30),

                  Container(
                    width: 420,
                    height: 420, // Ajustado levemente para garantir que não corte
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: _neonPurple, 
                        width: 3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: _neonPurple.withOpacity(0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 0),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: MemoryGameFuture(onWin: _onGameWin),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            bottom: 25,
            left: 25,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                foregroundColor: _neonCyan,
                side: BorderSide(color: _neonCyan, width: 2),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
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

          if (showWinMessage)
            Container(
              color: Colors.black.withOpacity(0.85), // Fundo mais escuro para foco
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2D1B4E), // Roxo fundo do modal
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: _neonCyan, // Borda neon
                      width: 3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: _neonCyan.withOpacity(0.5),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  width: 320,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Sistema Reiniciado!',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: _neonCyan,
                          shadows: [
                             Shadow(color: _neonCyan, blurRadius: 5)
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        'O Cristal da Era Futura foi capturado!',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 25),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Voltar
                          TextButton(
                            onPressed: () {
                              setState(() => showWinMessage = false);
                              Navigator.pop(context);
                            },
                            child: Text(
                              'Voltar',
                              style: TextStyle(
                                color: _neonPink,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(width: 16),

                          // Continuar
                          ElevatedButton(
                            onPressed: () {
                              // NAVEGAÇÃO ADICIONADA AQUI
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const EraFuturaCristalScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _neonPurple, // Botão Roxo Vibrante
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 5,
                              shadowColor: _neonPurple,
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

class MemoryGameFuture extends StatefulWidget {
  final VoidCallback onWin;

  const MemoryGameFuture({super.key, required this.onWin});

  @override
  State<MemoryGameFuture> createState() => _MemoryGameFutureState();
}

class _MemoryGameFutureState extends State<MemoryGameFuture> {
  final List<String> _elements = [
    '🛸', 
    '🤖', 
    '👾', 
    '🚀', 
    '☢️', 
    '🛰️',
    '🪐',
    '👽', 
  ];

  late List<_CardFuture> _cards;

  _CardFuture? _first;
  _CardFuture? _second;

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

    _cards = items.map((e) => _CardFuture(content: e)).toList();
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
      if (!mounted) return;
      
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
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final card = _cards[index];

        // Cores das cartas
        final Color cardBack = const Color(0xFF311B92); // Roxo Escuro (Deep Purple)
        final Color cardFront = const Color(0xFF651FFF); // Roxo Elétrico
        final Color cardMatched = const Color(0xFF00F0FF); // Verde Neon (Sucesso)

        return GestureDetector(
          onTap: () => _onTap(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            decoration: BoxDecoration(
              color: card.matched
                  ? cardMatched
                  : (card.revealed ? cardFront : cardBack),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: card.revealed || card.matched 
                    ? Colors.white 
                    : const Color(0xFF00F0FF), // Borda Ciano quando fechada
                width: 2,
              ),
              boxShadow: [
                if (card.revealed || card.matched)
                  BoxShadow(
                    color: (card.matched ? cardMatched : cardFront).withOpacity(0.6),
                    blurRadius: 10,
                    spreadRadius: 1,
                  )
              ],
            ),
            child: Center(
              child: Text(
                card.revealed || card.matched ? card.content : '?',
                style: TextStyle(
                  fontSize: 28,
                  color: card.matched 
                      ? Colors.black 
                      : (card.revealed ? Colors.white : const Color(0xFF00F0FF)),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CardFuture {
  final String content;
  bool revealed;
  bool matched;

  _CardFuture({
    required this.content,
    this.revealed = false,
    this.matched = false,
  });
}