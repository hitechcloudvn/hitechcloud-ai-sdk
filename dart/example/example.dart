// Example: credentials come from HITECHCLOUD_AI_KEY.
// Run: dart run example/example.dart
import 'package:hitechcloud_ai/hitechcloud_ai.dart';

Future<void> main() async {
  final client = Ai();
  try {
    final result = await client.models.listModels();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
