import 'package:flutter/material.dart';
import 'package:flutter_ai_toolkit/flutter_ai_toolkit.dart';
import 'package:ollama_dart/ollama_dart.dart' as ollama;

class LocalAIProvider extends ChangeNotifier implements LlmProvider {
  final _client = ollama.OllamaClient(
    config: const ollama.OllamaConfig(
      //baseUrl: 'http://10.0.2.2:11434',
      baseUrl: 'http://localhost:11434',
    ),
  );

  List<ChatMessage> _history = [];

  @override
  Iterable<ChatMessage> get history => _history;

  @override
  set history(Iterable<ChatMessage> value) {
    _history = value.toList();
    notifyListeners();
  }

  @override
  Stream<String> generateStream(
      String prompt, {
        Iterable<Attachment> attachments = const [],
      }) async* {
    print("generateStream called");
    print("Prompt: $prompt");

    try {
      final stream = _client.chat.createStream(
        request: ollama.ChatRequest(
          model: 'amplifyabhi',
          messages: [
            ollama.ChatMessage.user(prompt),
          ],
        ),
      );

      await for (final chunk in stream) {
        print("Chunk: ${chunk.message?.content}");

        final text = chunk.message?.content;
        if (text != null && text.isNotEmpty) {
          yield text;
        }
      }

      print("Stream finished");
    } catch (e, st) {
      print("ERROR: $e");
      print(st);
    }
  }

  @override
  Stream<String> sendMessageStream(
      String prompt, {
        Iterable<Attachment> attachments = const [],
      }) async* {

    _history.add(
      ChatMessage.user(prompt, attachments),
    );

    final aiMessage = ChatMessage.llm();
    _history.add(aiMessage);

    notifyListeners();

    await for (final chunk in generateStream(
      prompt,
      attachments: attachments,
    )) {
      aiMessage.append(chunk);

      notifyListeners();

      yield chunk;
    }
  }
}