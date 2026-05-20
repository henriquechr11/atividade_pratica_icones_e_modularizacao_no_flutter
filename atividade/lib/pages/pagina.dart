import 'package:flutter/material.dart';

class PaginaScreen extends StatefulWidget {
  const PaginaScreen({super.key});

  @override
  State<PaginaScreen> createState() => _PaginaScreenState();
}

class _PaginaScreenState extends State<PaginaScreen> {
  String _mensagemClique = "Nenhum botão clicado ainda.";

  void _navegarPara(String titulo) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetalheScreen(titulo: titulo),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Cards'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blueGrey.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blueGrey.shade200),
            ),
            child: Text(
              _mensagemClique,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                CardIcone(
                  icone: Icons.person,
                  titulo: 'Perfil',
                  descricao: 'Gerencie suas informações pessoais e conta.',
                  textoBotao: 'Acessar',
                  cor: Colors.blue.shade700,
                  onPressedBotao: () {
                    setState(() {
                      _mensagemClique = "Você clicou em Perfil";
                    });
                    _navegarPara('Perfil');
                  },
                ),
                CardIcone(
                  icone: Icons.settings,
                  titulo: 'Configurações',
                  descricao: 'Ajuste as preferências e notificações do app.',
                  textoBotao: 'Abrir',
                  cor: Colors.teal.shade700,
                  onPressedBotao: () {
                    setState(() {
                      _mensagemClique = "Você clicou em Configurações";
                    });
                    _navegarPara('Configurações');
                  },
                ),
                CardIcone(
                  icone: Icons.favorite,
                  titulo: 'Favoritos',
                  descricao: 'Visualize os itens salvos na sua lista.',
                  textoBotao: 'Ver todos',
                  cor: Colors.red.shade600,
                  onPressedBotao: () {
                    setState(() {
                      _mensagemClique = "Você clicou em Favoritos";
                    });
                    _navegarPara('Favoritos');
                  },
                ),
                CardIcone(
                  icone: Icons.notifications,
                  titulo: 'Notificações',
                  descricao: 'Confira as últimas novidades e avisos urgentes.',
                  textoBotao: 'Checar',
                  cor: Colors.amber.shade800,
                  onPressedBotao: () {
                    setState(() {
                      _mensagemClique = "Você clicou em Notificações";
                    });
                    _navegarPara('Notificações');
                  },
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            color: Colors.blueGrey.shade900,
            child: const Text(
              'Desenvolvido por: henrique santos tavaes',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CardIcone extends StatelessWidget {
  final IconData icone;
  final String titulo;
  final String descricao;
  final String textoBotao;
  final Color cor;
  final VoidCallback onPressedBotao;

  const CardIcone({
    super.key,
    required this.icone,
    required this.titulo,
    required this.descricao,
    required this.textoBotao,
    required this.cor,
    required this.onPressedBotao,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: cor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(40),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icone,
            color: Colors.white,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  descricao,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withAlpha(200),
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: onPressedBotao,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: cor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(textoBotao),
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

class DetalheScreen extends StatelessWidget {
  final String titulo;

  const DetalheScreen({super.key, required this.titulo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Página de $titulo',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Voltar'),
            ),
          ],
        ),
      ),
    );
  }
}
