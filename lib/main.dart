import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:projeto_jogos/providers/app_provider.dart';
import 'package:projeto_jogos/pages/login_page.dart';

void main() {
  runApp(
    // provider para o app todo
    ChangeNotifierProvider(
      create: (context) => AppProvider(),
      child: MaterialApp(
        title: 'SawooGames',
        debugShowCheckedModeBanner: false,
        // tira o efeito de esticar a lista qndo nao tem mais para cima ou para baixo 
        // ( estava tendo problemas com isso e decidi deixar comentado)
        scrollBehavior: MaterialScrollBehavior().copyWith(overscroll: false),
        // tema escuro ( com a cor roxa )
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Color.fromRGBO(139, 92, 246, 1),
            brightness: Brightness.dark,
          ),
          scaffoldBackgroundColor: Color.fromRGBO(15, 15, 20, 1),
          // appbar do aplicativo
          appBarTheme: AppBarTheme(
            backgroundColor: Color.fromRGBO(15, 15, 20, 1),
            foregroundColor: Colors.white,
            scrolledUnderElevation: 0,
            centerTitle: false, // coloca o titulo da appbar na esquerda
            titleTextStyle: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        home: LoginPage(),
      ),
    ),
  );
}
