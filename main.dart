import 'package:flutter/material.dart';

void main() => runApp(const ChatPrivadoApp());

class ChatPrivadoApp extends StatelessWidget {
  const ChatPrivadoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CHAT PRIVADO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF087E70)),
        useMaterial3: true,
      ),
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  final aliasController = TextEditingController();
  final codeController = TextEditingController();
  String? alias;

  @override
  void dispose() {
    aliasController.dispose();
    codeController.dispose();
    super.dispose();
  }

  void showChat({required bool createRoom}) {
    final chosenAlias = aliasController.text.trim();
    if (chosenAlias.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escribe un alias para continuar.')),
      );
      return;
    }
    if (!createRoom && codeController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escribe el código de invitación.')),
      );
      return;
    }
    setState(() => alias = chosenAlias);
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => ChatPage(
        alias: chosenAlias,
        roomCode: createRoom ? 'DEMO-4821' : codeController.text.trim(),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 28),
                  const CircleAvatar(
                    radius: 38,
                    backgroundColor: Color(0xFF087E70),
                    child: Icon(Icons.shield_outlined, color: Colors.white, size: 42),
                  ),
                  const SizedBox(height: 18),
                  Text('CHAT PRIVADO',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    )),
                  const SizedBox(height: 8),
                  const Text(
                    'Entra a una sala usando un alias y un código de invitación.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  TextField(
                    controller: aliasController,
                    maxLength: 24,
                    decoration: const InputDecoration(
                      labelText: 'Tu alias',
                      hintText: 'Ej. LunaAzul',
                      prefixIcon: Icon(Icons.person_outline),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () => showChat(createRoom: true),
                    icon: const Icon(Icons.add),
                    label: const Text('Crear sala de demostración'),
                  ),
                  const SizedBox(height: 22),
                  const Row(children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text('O UNIRME A UNA SALA'),
                    ),
                    Expanded(child: Divider()),
                  ]),
                  const SizedBox(height: 18),
                  TextField(
                    controller: codeController,
                    textCapitalization: TextCapitalization.characters,
                    decoration: const InputDecoration(
                      labelText: 'Código de invitación',
                      hintText: 'Ej. ABCD-1234',
                      prefixIcon: Icon(Icons.key_outlined),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => showChat(createRoom: false),
                    icon: const Icon(Icons.login),
                    label: const Text('Entrar a la sala'),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'PROTOTIPO: esta versión muestra la interfaz. Los mensajes todavía no se envían por Internet. La conexión privada y los códigos reales se agregarán en el siguiente paso.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ChatPage extends StatefulWidget {
  final String alias;
  final String roomCode;

  const ChatPage({super.key, required this.alias, required this.roomCode});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final messageController = TextEditingController();
  final messages = <Map<String, String>>[
    {'alias': 'Moderación', 'text': 'Bienvenido. Esta es una sala de demostración.'},
    {'alias': 'UsuarioDemo', 'text': 'Hola a todos 👋'},
  ];

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  void sendMessage() {
    final text = messageController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      messages.add({'alias': widget.alias, 'text': text});
      messageController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Sala de demostración'),
          Text('Código: ${widget.roomCode}',
            style: const TextStyle(fontSize: 12)),
        ]),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: const Text(
              'Vista de prueba · Los mensajes solo se guardan en este dispositivo.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final item = messages[index];
                final mine = item['alias'] == widget.alias;
                return Align(
                  alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 300),
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: mine
                        ? Theme.of(context).colorScheme.primaryContainer
                        : Theme.of(context).colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item['alias'] ?? '',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        const SizedBox(height: 4),
                        Text(item['text'] ?? ''),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Row(children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    decoration: const InputDecoration(
                      hintText: 'Escribe un mensaje...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: sendMessage,
                  icon: const Icon(Icons.send),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
