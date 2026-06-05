import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TelaCadastro extends StatelessWidget {
  const TelaCadastro({super.key});

  @override
  Widget build(BuildContext context) {
    //
    final emailController = TextEditingController();
    final senhaController = TextEditingController();
    //
    return Scaffold(
      appBar: AppBar(
        //
        leading: Image.asset(
          'images/logo.png',
          width: 40,
          height: 40,
        ),
        //
        title: const Text(
          'Cantinho do pastel',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 255, 115, 0),
        elevation: 0,
      ),
      //
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF59E0B), Color.fromRGBO(234, 88, 12, 1)],
          ),
        ),
        //
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //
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
                //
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
              const SizedBox(height: 15),
              //
              const Text(
                'Criar Conta no Cantinho',
                style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              //
              const SizedBox(height: 15),
              //
              const Text(
                'Cadastre-se para acessar o sistema completo',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.white70,
                ),
                textAlign: TextAlign.center,
              ),
              //
              const SizedBox(height: 30),
              //
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                //
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  //
                  child: Column(
                    children: [
                      //
                      TextField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: 'E-mail para cadastro',
                          prefixIcon: const Icon(Icons.email),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      //
                      const SizedBox(height: 24),
                      //
                      TextField(
                        controller: senhaController,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: 'Senha (mínimo 6 caracteres)',
                          prefixIcon: const Icon(Icons.lock),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      //
                      const SizedBox(height: 24),
                      //
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () async {
                            // Validação se os campos estão vazios antes do Firebase
                            if (emailController.text.isEmpty ||
                                senhaController.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        '❌ Por favor, preencha todos os campos.')),
                              );
                              return;
                            }

                            try {
                              // Conectando ao Firebase Auth para criar usuário
                              await FirebaseAuth.instance
                                  .createUserWithEmailAndPassword(
                                email: emailController.text.trim(),
                                password: senhaController.text.trim(),
                              );

                              // Se der certo, avisa e volta para a tela de Login
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text(
                                          '🎉 Conta criada com sucesso! Faça login.')),
                                );
                                Navigator.pop(context);
                              }
                            } on FirebaseAuthException catch (e) {
                              // Se der erro no Firebase, avisa o usuário
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text('❌ Erro: ${e.message}')),
                                );
                              }
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFF59E0B),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Cadastrar',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      //
                      const SizedBox(height: 15),
                      //
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(
                              context); // Remove a tela de cadastro e volta para o Login
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.orange,
                        ),
                        child: const Text('Já tem conta? Ir para o Login'),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              //
              const SizedBox(height: 60),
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
              const SizedBox(height: 1),
            ],
          ),
        ),
      ),
    );
  }
}
