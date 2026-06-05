import 'package:flutter/material.dart';

class CardapioPage extends StatelessWidget {
  const CardapioPage({super.key});
//
  @override
  Widget build(BuildContext context) {
    //
    return Scaffold(
      //
      appBar: AppBar(
        title: const Text('Cardápio'),
        backgroundColor: Colors.orange,
        leading: Image.asset(
          'images/logo.png',
          width: 40,
          height: 40,
        ),
      ),
      //
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF59E0B),
              Color.fromRGBO(234, 88, 12, 1),
            ],
          ),
        ),
        child: Center(
          child: Column(
            //
            mainAxisAlignment: MainAxisAlignment.center,
            //
            children: [
              // 
              const Spacer(),
              //
              const Text(
                'Cardápio em breve!',
                style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
              ),
              //
              const SizedBox(height: 24),
              //
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.orange,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Voltar para a Home',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              //
              const Spacer(),
              //
              const Divider(color: Colors.white24, thickness: 1),
              const SizedBox(height: 15),
              //
              const Text(
                '© 2026 Cantinho do Pastel. Todos os direitos reservados.',
                style: TextStyle(color: Colors.white54, fontSize: 10),
                textAlign: TextAlign.center,
              ),
              //
              const SizedBox(height: 2),
              //
              const Text(
                'Desenvolvido por Ryan',
                style: TextStyle(color: Colors.white38, fontSize: 9),
                textAlign: TextAlign.center,
              ),
              //
              const SizedBox(
                  height: 15), 
            ],
          ),
        ),
      ),
    );
  }
}
