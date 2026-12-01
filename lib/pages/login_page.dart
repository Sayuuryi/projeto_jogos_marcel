import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:projeto_jogos/providers/app_provider.dart';
import 'package:projeto_jogos/pages/cadastro_page.dart';
import 'package:projeto_jogos/pages/home_page.dart';
import 'package:projeto_jogos/widgets/botao_principal.dart';
import 'package:projeto_jogos/widgets/campo_texto.dart';
import 'package:projeto_jogos/widgets/logo_app.dart';
import 'package:projeto_jogos/widgets/titulo_tela.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // texto dos campos de login e senha
  TextEditingController loginController = TextEditingController();
  TextEditingController senhaController = TextEditingController();

  // mostra aviso embaixo da tela " snackbar "
  void mostrarMensagem(String texto) {
    // apaga os avisos antigos se clicar varias vezes
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  void entrar() async {
    // verifica se tem campos vazios
    if (loginController.text.isEmpty || senhaController.text.isEmpty) {
      mostrarMensagem('Preencha login e senha');
      return;
    }

    AppProvider provider = context.read<AppProvider>();
    bool deuCerto = await provider.entrar(loginController.text, senhaController.text);

    if (!mounted) return; // verifica se a tela ainda esta aberta

    if (deuCerto) {
      provider.carregarJogos(); // verifica se deu certo e se sim ele busca os jogos
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    } else {
      mostrarMensagem('Login ou senha inválidos');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LogoApp(),
              SizedBox(height: 40),
              TituloTela(
                titulo: 'Entrar',
                subtitulo: 'Faça login com a sua conta',
              ),
              SizedBox(height: 20),
              CampoTexto(
                controller: loginController,
                texto: 'Login',
                icone: Icons.person,
              ),
              SizedBox(height: 15),
              CampoTexto(
                controller: senhaController,
                texto: 'Senha',
                icone: Icons.lock,
                senha: true,
              ),
              SizedBox(height: 25),
              BotaoPrincipal(texto: 'Entrar', onPressed: entrar),
              SizedBox(height: 15),
              // vai para a tela de cadastro
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CadastroPage()),
                  );
                },
                child: Text('Não tem conta? Clique aqui para se cadastrar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
