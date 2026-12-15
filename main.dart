
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final controller = TextEditingController();
  final messages = [
    {"name": "JC", "text": "Let's hang out?"},
    {"name": "Me", "text": "Sure, wait!"},
  ];

  void sendMessage() {
    if (controller.text.trim().isEmpty) return;
    setState(() {
      messages.add({"name": "Me", "text": controller.text.trim()});
      controller.clear();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Assignment #1",
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1E1E1E),
      ),

      drawer: Drawer(
        backgroundColor: const Color(0xFF1E1E1E),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple),
              child: Center(
                child: Text("MENU",
                    style: TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold)),
              ),
            ),
            for (var menu in ["Profile", "Messages", "Settings"])
              ListTile(
                leading: const Icon(Icons.arrow_forward_ios, size: 18),
                title: Text(menu),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.pop(context),
              ),
          ],
        ),
      ),

      body: const Center(
        child: Text("CHAT NA!",
            style: TextStyle(fontSize: 24, color: Colors.white70)),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.chat),
        onPressed: () => showDialog(
          context: context,
          builder: (context) => StatefulBuilder(
            builder: (context, update) => AlertDialog(
              backgroundColor: const Color(0xFF252525),
              title: const Text("Chat with JC"),
              content: SizedBox(
                width: 300,
                height: 350,
                child: Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: messages.length,
                        itemBuilder: (context, i) {
                          bool isMe = messages[i]["name"] == "Me";
                          return Align(
                            alignment: isMe
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: isMe
                                    ? Colors.deepPurple
                                    : Colors.grey.shade800,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Text(messages[i]["text"]!),
                            ),
                          );
                        },
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: controller,
                            onSubmitted: (_) {
                              sendMessage();
                              update(() {});
                            },
                            decoration: const InputDecoration(
                              hintText: "Type a message...",
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            sendMessage();
                            update(() {});
                          },
                          icon: const Icon(Icons.send,
                              color: Colors.deepPurpleAccent),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Close"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
