import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // 🔹 FUNDO (balões)
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 233, 86, 86),
                  Color.fromARGB(255, 83, 21, 16),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          Positioned.fill(
            child: Opacity(
              opacity: 1,
              child: Image.asset(
                'assets/baloesvermelho.png', // 👉 sua imagem de balões
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔹 CONTEÚDO
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                // 🔹 LOGO
      Container(
  padding: const EdgeInsets.all(2),
  decoration: BoxDecoration(
    border: Border.all(
      color: Color.fromARGB(255, 0, 0, 0),
      width: 4,
    ),
    borderRadius: BorderRadius.circular(15),
  ),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(10), // 👉 menor que a borda
    child: Image.asset(
      'assets/logo.png',
      width: 100,
    ),
  ),
),

                const SizedBox(height: 20),

                // 🔹 CARD LOGIN
                Container(
                  width: 320,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 82, 15, 15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Text(
                        "E-mail:",
                        style: TextStyle(
                                  color: Color.fromARGB(255, 255, 255, 255),
                                  fontWeight: FontWeight.bold,
                                ),
                      ),

                      const SizedBox(height: 5),

                      TextField(
                        decoration: InputDecoration(
                          hintText: "Exemplo@gmail.com",
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        "Senha:",
                        style: TextStyle(
                                  color: Color.fromARGB(255, 255, 255, 255),
                                  fontWeight: FontWeight.bold,
                                ),
                      ),

                      const SizedBox(height: 5),

                      TextField(
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: "ExemploSenha123",
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // 🔹 BOTÃO
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 218, 43, 43),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text(
                            "Entrar",
                            style: TextStyle(
                                  color: Color.fromARGB(255, 255, 255, 255),
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // 🔹 CADASTRO
                      Center(
                        child: RichText(
                          text: const TextSpan(
                            text: "Não possui uma conta? ",
                            style: TextStyle(
                                  color: Color.fromARGB(255, 255, 255, 255),
                                  fontWeight: FontWeight.bold,
                                ),
                            children: [
                              TextSpan(
                                text: "Cadastrar",
                                style: TextStyle(
                                  color: Color.fromARGB(255, 255, 12, 12),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}