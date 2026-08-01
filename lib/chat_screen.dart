import 'package:flutter/material.dart';
import 'package:flutter_local_ai/local_ai_provider.dart';
import 'package:flutter_ai_toolkit/flutter_ai_toolkit.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late final LocalAIProvider provider;

  @override
  void initState() {
    super.initState();
    provider = LocalAIProvider();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Local On-Device AI Agent"),
      ),
      body: LlmChatView(
        provider: provider,
      ),
    );
  }
}