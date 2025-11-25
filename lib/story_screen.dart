import 'package:flutter/material.dart';
import 'package:game/portal_transition.dart';

class StoryScreen extends StatefulWidget {
  const StoryScreen({super.key});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> {
  int _currentTextIndex = 0;

  final List<String> _storyTexts = [
    '''
"Em um mundo onde o tempo deixou de seguir um único fluxo, eras inteiras começaram a colidir. 
Ruínas antigas surgem em meio a cidades modernas, e máquinas do futuro vagam por campos esquecidos.

No centro desse caos está KAI — um jovem explorador que, ao tocar um fragmento de cristal reluzente, descobre o poder de manipular o tempo. 
Ele pode congelar momentos, acelerar processos e até retroceder o que já aconteceu."
''',
    '''
"Guiado pela cientista temporal ALIA, Kai parte em uma jornada por três eras:
  
  Era Antiga — onde civilizações perdidas guardam o segredo da origem dos Cristais Cronais.

  Era Presente — uma cidade moderna em colapso, fragmentada por paradoxos temporais.

  Era Futura — um mundo dominado por tecnologia corrompida, onde o próprio tempo é instável."
''',
    '''
"Seu objetivo é reunir os Cristais Cronais e restaurar o fluxo temporal antes que toda a realidade se desfaça. 
Mas ao final, Kai deverá escolher: restaurar o tempo... ou reescrever a história."
'''
  ];

  @override
  void initState() {
    super.initState();
    _startStorySequence();
  }

  void _startStorySequence() async {
    for (int i = 0; i < _storyTexts.length - 1; i++) {
      await Future.delayed(const Duration(seconds: 8));
      if (mounted) {
        setState(() {
          _currentTextIndex = i + 1;
        });
      }
    }
  }

  void _startAdventure() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Iniciando aventura...')),
    );
    // Depois aqui vai o Navigator.push() para a Fase 1
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0A0A1A), Color(0xFF001A26)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(50),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Personagem narrador
                Expanded(
                  flex: 4,
                  child: Center(
                    child: Image.asset(
                      'assets/images/narrador.png',
                      fit: BoxFit.contain,
                      height: 230,
                    ),
                  ),
                ),

                // Texto narrado
                Expanded(
                  flex: 5,
                  child: AnimatedSwitcher(
                    duration: const Duration(seconds: 1),
                    child: Text(
                      _storyTexts[_currentTextIndex],
                      key: ValueKey<int>(_currentTextIndex),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 17,
                        height: 1.5,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // Botão aparece só ao final da narrativa
                if (_currentTextIndex == _storyTexts.length - 1)
                 ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PortalTransitionScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyanAccent,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    'INICIAR AVENTURA',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),


                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
