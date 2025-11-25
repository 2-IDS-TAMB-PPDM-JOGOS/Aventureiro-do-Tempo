import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import 'era_antiga_cristal.dart'; // <-- próxima tela

class AncientSignScreen extends StatefulWidget {
  const AncientSignScreen({super.key});

  @override
  State<AncientSignScreen> createState() => _AncientSignScreenState();
}

class _AncientSignScreenState extends State<AncientSignScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B2416), // marrom escuro terroso
      body: Stack(
        children: [
          // 🌄 Conteúdo principal
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Desafio da Antiguidade',
                    style: TextStyle(
                      color: Color(0xFFFFD180), // dourado claro
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'Para restaurar o fluxo do tempo e avançar para a próxima Era, '
                    'você deve recuperar o Cristal da Antiguidade. '
                    'Resolva o enigma antigo para provar sua sabedoria!',
                    style: TextStyle(
                      color: Color(0xFFE0C7A7),
                      fontSize: 17,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 50),

                  // ⚔️ Espaço reservado para o jogo
                  Container(
                    width: 380,
                    height: 320,
                    decoration: BoxDecoration(
                      color: const Color(0xFF5A3A22),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: const Color(0xFFFFD180),
                        width: 4,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.6),
                          blurRadius: 10,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: MemoryGame3x2(), // <-- Jogo dentro do container
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 🔙 Botão “Voltar” — canto inferior esquerdo
          Positioned(
            bottom: 25,
            left: 25,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD7BFA5),
                foregroundColor: const Color(0xFF3B2416),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
        ],
      ),
    );
  }
}

// ------------------------------------------------------
// 🧩 JOGO DA MEMÓRIA 3x2 — com pares exatos (3 pares)
// ------------------------------------------------------

class MemoryGame3x2 extends StatefulWidget {
  const MemoryGame3x2({super.key});

  @override
  State<MemoryGame3x2> createState() => _MemoryGame3x2State();
}

class _MemoryGame3x2State extends State<MemoryGame3x2> {
  final List<String> _elements = [
    '📜',
    '🏺',
    '🗿',
  ]; // 3 símbolos antigos

  late List<_MemoryCard> _cards;
  _MemoryCard? _first;
  _MemoryCard? _second;
  bool _waiting = false;
  int _matches = 0;

  @override
  void initState() {
    super.initState();
    _newGame();
  }

  void _newGame() {
    final items = List<String>.from(_elements)..addAll(_elements); // pares exatos
    items.shuffle(Random());
    _cards = items.map((e) => _MemoryCard(content: e)).toList();
    _first = null;
    _second = null;
    _waiting = false;
    _matches = 0;
    setState(() {});
  }

  void _onCardTap(int index) async {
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
        await Future.delayed(const Duration(milliseconds: 400));
        _showWinDialog();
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

  void _showWinDialog() {
    showDialog(
      context: context,
      barrierDismissible: false, // impede fechar clicando fora
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF5A3A22),
        title: const Text(
          'Cristal restaurado! ✨',
          style: TextStyle(color: Color(0xFFFFD180)),
          textAlign: TextAlign.center,
        ),
        content: const Text(
          'Você provou sua sabedoria e restaurou o Cristal da Antiguidade!',
          style: TextStyle(color: Color(0xFFE0C7A7)),
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // fecha o diálogo
              // vai direto para a próxima tela (era_antiga_cristal)
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const EraAntigaCristalScreen(),
                ),
              );
            },
            child: const Text(
              'Fechar',
              style: TextStyle(
                color: Color(0xFFFFD180),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double gridSize = 320;
    final double cardSize = gridSize / 3 - 8;

    return SizedBox(
      width: gridSize,
      height: gridSize * 0.75, // 3x2 layout
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _cards.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3 colunas
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
        ),
        itemBuilder: (context, index) {
          final card = _cards[index];
          return GestureDetector(
            onTap: () => _onCardTap(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              decoration: BoxDecoration(
                color: card.matched
                    ? Colors.amber.shade200
                    : (card.revealed
                        ? Colors.amber.shade100
                        : Colors.brown.shade300),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.brown.shade800,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 4,
                    offset: const Offset(2, 2),
                  )
                ],
              ),
              child: Center(
                child: Text(
                  card.revealed || card.matched ? card.content : '',
                  style: TextStyle(
                    fontSize: cardSize / 2.3,
                    color: Colors.brown.shade900,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _MemoryCard {
  final String content;
  bool revealed;
  bool matched;
  _MemoryCard({
    required this.content,
    this.revealed = false,
    this.matched = false,
  });
}
