import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'login.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
//
  final List<Map<String, String>> meusDestaques = const [
    {'nome': 'Pastel Estados Unidos', 'preco': 'R\$29,90'},
    {'nome': 'Pastel Araretama', 'preco': 'R\$24,00'},
    {'nome': 'Pastel Creme Ninho com Nutella e Morango', 'preco': 'R\$26,00'},
    {'nome': 'Pastel Churrasco', 'preco': 'R\$25,00'},
  ];
//
  final List<Map<String, String>> escolher = const [
    {
      'titulo': '🥟 Massa Crocante',
      'sub': ' Feita na hora, com ingredientes selecionados e receita especial',
    },
    {
      'titulo': '⚡ Entrega Rápida',
      'sub': 'Seu pastel quentinho na sua casa em até 40 minutos',
    },
    {
      'titulo': '💳 Pague como quiser',
      'sub': 'Aceitamos PIX, cartão de crédito, débito e dinheiro',
    }
  ];
//
  final List<Map<String, String>> hora = const [
    {
      'titulo': '🌙 Segunda-feira',
      'sub': 'FECHADO',
    },
    {
      'titulo': '🌙 Terça-feira',
      'sub': 'FECHADO',
    },
    {
      'titulo': '🌙 Quarta-feira',
      'sub': '19:00 - 23:30',
    },
    {
      'titulo': '🌙 Quinta-feira',
      'sub': '19:00 - 23:30',
    },
    {
      'titulo': '⭐ Sexta-feira',
      'sub': '07:00 - 23:30',
    },
    {
      'titulo': '⭐ Sábado-feira',
      'sub': '07:00 - 23:30',
    },
    {
      'titulo': '⭐ Domingo-feira',
      'sub': '07:00 - 23:30',
    },
  ];
  //
  final List<Map<String, String>> local = const [
    {
      'titulo': 'Avenida Mário Nogueira da Silva, 328',
      'sub': 'Conj. Res. Araretama',
      'sub1': 'Pindamonhangaba - SP',
      'sub2': 'CEP: 12426-330',
    }
  ];

  //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Image.asset(
          'images/logo.png',
          width: 40,
          height: 40,
        ),
        title: const Text(
          'Cantinho do pastel',
          style: TextStyle(
              color: Color.fromARGB(255, 255, 255, 255),
              fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 255, 115, 0),
        elevation: 0,
      ),
      //
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF59E0B), Color.fromRGBO(234, 88, 12, 1)],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 120,
                  width: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(60),
                    child: Image.asset(
                      'images/logo.png',
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                //
                const SizedBox(height: 20),
                const Text(
                  'Pastelaria Artesanal',
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                //
                const SizedBox(height: 10),
                const Text(
                  'O melhor pastel da região, feito na hora com ingredientes selecionados e massa crocante!',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white70,
                  ),
                  textAlign: TextAlign.center,
                ),
                //
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const TelaLogin()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.orange,
                  ),
                  child: const Text('Veja cardapio completo'),
                ),
                //
                const SizedBox(height: 50),
                const Divider(color: Colors.white24, thickness: 1),
                //
                const SizedBox(height: 15),
                const Text('🔥 Por que escolher a gente?',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 15),
                ...escolher.map((escolhe) {
                  return cardEscolhe(
                    escolhe['titulo']!,
                    escolhe['sub']!,
                  );
                }),
                //
                const SizedBox(height: 60),
                const Divider(color: Colors.white24, thickness: 1),
                //
                const SizedBox(height: 15),
                const Text('🥟 Produtos em Destaque',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 15),
                ...meusDestaques.map((produto) {
                  return cardPastel(
                    produto['nome']!,
                    produto['preco']!,
                  );
                }),
                //
                const SizedBox(height: 60),
                const Divider(color: Colors.white24, thickness: 1),
                //
                const Text('🕐 Horário de Funcionamento',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 15),
                ...hora.map((horas) {
                  return cardHoras(
                    horas['titulo']!,
                    horas['sub']!,
                  );
                }),
                //
                const SizedBox(height: 40),
                const Divider(color: Colors.white24, thickness: 1),
                const SizedBox(height: 15),
                const Text('📍 Onde Estamos',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 15),
                ...local.map((onde) {
                  return cardOnde(
                    onde['titulo']!,
                    onde['sub']!,
                    onde['sub1']!,
                    onde['sub2']!,
                  );
                }),

                //
                const SizedBox(height: 40),
                const Divider(color: Colors.white24, thickness: 1),
                const SizedBox(height: 15),
                //

                Container(
                  width: double.infinity,
                  margin:
                      const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      )
                    ],
                  ),
                  child: const Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('📞 Faça seu pedido',
                                style: TextStyle(
                                  color: Color.fromARGB(255, 0, 0, 0),
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                )),
                            SizedBox(height: 2),
                            Text(
                              'Mande uma mensagem no WhatsApp 📞 (12) 99103-1587',
                              style: TextStyle(
                                color: Colors.orange,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            )
                          ],
                        )
                      ]),
                ),

                //
                const SizedBox(height: 60),
                const Divider(color: Colors.white24, thickness: 1),
                const SizedBox(height: 15),
                const Text(
                  '© 2026 Cantinho do Pastel. Todos os direitos reservados.',
                  style: TextStyle(color: Colors.white54, fontSize: 10),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 2),
                const Text(
                  'Desenvolvido por Ryan',
                  style: TextStyle(color: Colors.white38, fontSize: 9),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 1),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget cardEscolhe(String titulo, String sub) {
  return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(titulo,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.black)),
        subtitle: Text(
          sub,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange),
        ),
      ));
}

Widget cardPastel(String nome, String preco) {
  return Card(
    margin: const EdgeInsets.symmetric(vertical: 8),
    child: ListTile(
      title: Text(nome,
          style: const TextStyle(
              fontWeight: FontWeight.bold, color: Colors.black)),
      subtitle: Text(
        preco,
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange),
      ),
      trailing: const Icon(Icons.add_shopping_cart, color: Colors.orange),
    ),
  );
}

Widget cardHoras(String titulo, String sub) {
  return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(titulo,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.black)),
        subtitle: Text(
          sub,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange),
        ),
      ));
}

Widget cardOnde(String titulo, String sub, String sub1, String sub2) {
  return Card(
    margin: const EdgeInsets.symmetric(vertical: 8),
    child: ListTile(
      title: Text(
        titulo,
        style:
            const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          Text(
            sub,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.orange),
          ),
          Text(
            sub1,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.orange),
          ),
          Text(
            sub2,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.orange),
          ),
          ElevatedButton(
            onPressed: () async {
              final Uri url =
                  Uri.parse('https://maps.app.goo.gl/XJSCD6ByfrSCjsgn7');
              if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
                throw Exception('Não foi possível abrir o mapa');
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.orange,
            ),
            child: const Text('📍 Ver no Google Maps '),
          ),
        ],
      ),
    ),
  );
}
