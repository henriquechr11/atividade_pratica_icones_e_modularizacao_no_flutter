import 'package:flutter/material.dart';
import '../widgets/card.dart';
import 'config.dart';
import 'favoritos.dart';
import 'notificações.dart';
import 'perfil.dart';

class PaginaScreen extends StatelessWidget {
  const PaginaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Cards'),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          CustomCard(
            icone: Icons.star,
            titulo: 'pagina favoritos',
            descricao: 'Clique abaixo para ir para a página favoritos.',
            textoBotao: 'favoritos',
            cor: Colors.blue,
            onPressedBotao: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ConfigPage()),
              );
            },
          ),
          CustomCard(
            icone: Icons.favorite,
            titulo: 'Pagina like',
            descricao: 'Clique abaixo para ir para a página que voce deu like .',
            textoBotao: 'like',
            cor: Colors.redAccent,
            onPressedBotao: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FavoritosPage()),
              );
            },
          ),
          CustomCard(
            icone: Icons.lightbulb,
            titulo: 'pagina Assistir novamente',
            descricao: 'Clique abaixo para ir para a página assistir novamente.',
            textoBotao: 'assistir novamente ',
            cor: Colors.amber.shade700,
            onPressedBotao: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const NotificacoesPage()),
              );
            },
          ),
          CustomCard(
            icone: Icons.settings,
            titulo: 'pagina configurações',
            descricao: 'Clique abaixo para ir para a página de conigurações.',
            textoBotao: 'config',
            cor: Colors.green,
            onPressedBotao: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PerfilPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
