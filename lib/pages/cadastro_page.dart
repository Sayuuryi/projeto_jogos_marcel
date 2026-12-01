import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:projeto_jogos/providers/app_provider.dart';
import 'package:projeto_jogos/widgets/botao_principal.dart';
import 'package:projeto_jogos/widgets/campo_texto.dart';
import 'package:projeto_jogos/widgets/logo_app.dart';
import 'package:projeto_jogos/widgets/titulo_tela.dart';

class CadastroPage extends StatefulWidget {
  const CadastroPage({super.key});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  TextEditingController loginController = TextEditingController();
  TextEditingController senhaController = TextEditingController();

  void mostrarMensagem(String texto) {
    // apaga os avisos antigos
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  void cadastrar() async {
    if (loginController.text.isEmpty || senhaController.text.isEmpty) {
      mostrarMensagem('Preencha login e senha');
      return;
    }

    AppProvider provider = context.read<AppProvider>();
    bool deuCerto = await provider.cadastrar(loginController.text, senhaController.text);

    if (!mounted) return;

    if (deuCerto) {
      mostrarMensagem('Conta criada! Faça o login');
      Navigator.pop(context); // volta pro login
    } else {
      mostrarMensagem('Esse login já existe');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(), // seta de voltar
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(30),
          child: Column(
            // mesma largura
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LogoApp(),
              SizedBox(height: 40),
              TituloTela(
                titulo: 'Criar conta',
                subtitulo: 'Escolha um login e uma senha',
              ),
              SizedBox(height: 20),
              CampoTexto(
                controller: loginController,
                texto: 'Login',
                icone: Icons.person_add,
              ),
              SizedBox(height: 15),
              CampoTexto(
                controller: senhaController,
                texto: 'Senha',
                icone: Icons.lock,
                senha: true,
              ),
              SizedBox(height: 25),
              BotaoPrincipal(texto: 'Cadastrar', onPressed: cadastrar),
              SizedBox(height: 15),
              // volta para o login
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Já tem conta? Clique aqui para entrar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
