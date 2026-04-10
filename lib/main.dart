import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class ThemeController {
  static bool isDark = true; // começa no escuro
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  void toggleTheme() {
    setState(() {
      ThemeController.isDark = !ThemeController.isDark;
    });
  }

  @override
  Widget build(BuildContext context) {

    bool isDark = ThemeController.isDark;

    return Scaffold(
      body: Stack(
        children: [

          // 🔥 FUNDO GRADIENTE
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [
                        const Color.fromARGB(255, 233, 86, 86),
                        const Color.fromARGB(255, 83, 21, 16),
                      ]
                    : [
                        const Color(0xFFA8D7D6),
                        const Color(0xFF8ED39A),
                      ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // 🔥 IMAGEM DE FUNDO
          Positioned.fill(
            child: Opacity(
              opacity: isDark ? 1 : 0.15,
              child: Image.asset(
                isDark
                    ? 'assets/baloesvermelho.png'
                    : 'assets/baloes.png',
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🔥 BOTÃO TROCAR TEMA
          Positioned(
            top: 40,
            right: 20,
            child: IconButton(
              onPressed: toggleTheme,
              icon: Icon(
                isDark ? Icons.light_mode : Icons.dark_mode,
                color: Colors.white,
                size: 28,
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
                      color: isDark
                          ? Colors.black
                          : const Color(0xFF1ABC9C),
                      width: 4,
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      isDark
                          ? 'assets/logo.png'
                          : 'assets/logobranca.png',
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
                    color: isDark
                        ? const Color.fromARGB(255, 82, 15, 15)
                        : const Color(0xFF9FB8A3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "E-mail:",
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      TextField(
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black,
                        ),
                        decoration: InputDecoration(
                          hintText: "Exemplo@gmail.com",
                          hintStyle: TextStyle(
                            color: isDark ? Colors.white70 : Colors.grey,
                          ),
                          filled: true,
                          fillColor: isDark
                              ? const Color.fromARGB(255, 60, 10, 10)
                              : Colors.white,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        "Senha:",
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      TextField(
                        obscureText: true,
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black,
                        ),
                        decoration: InputDecoration(
                          hintText: "ExemploSenha123",
                          hintStyle: TextStyle(
                            color: isDark ? Colors.white70 : Colors.grey,
                          ),
                          filled: true,
                          fillColor: isDark
                              ? const Color.fromARGB(255, 60, 10, 10)
                              : Colors.white,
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
                            backgroundColor: isDark
                                ? const Color.fromARGB(255, 218, 43, 43)
                                : const Color(0xFF4CAF50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text(
                            "Entrar",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // 🔹 CADASTRO
                      Center(
                        child: RichText(
                          text: TextSpan(
                            text: "Não possui uma conta? ",
                            style: TextStyle(
                              color: isDark ? Colors.white : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            children: [
                              TextSpan(
                                text: "Cadastrar",
                                style: TextStyle(
                                  color: isDark
                                      ? const Color.fromARGB(255, 255, 12, 12)
                                      : Colors.green,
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