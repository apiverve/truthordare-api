# Truth or Dare API - Dart/Flutter Client

The Truth or Dare API generates random truth questions and dare challenges for the classic party game. Features 400+ unique prompts with per-API-key tracking to avoid repeats.

[![pub package](https://img.shields.io/pub/v/apiverve_truthordare.svg)](https://pub.dev/packages/apiverve_truthordare)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Truth or Dare API](https://apiverve.com/marketplace/truthordare?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_truthordare: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_truthordare/apiverve_truthordare.dart';

void main() async {
  final client = TruthordareClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'type': 'random',
      'adult': 
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "type": "truth",
    "prompt": "What is the weirdest thing you've ever eaten?"
  }
}
```

## API Reference

- **API Home:** [Truth or Dare API](https://apiverve.com/marketplace/truthordare?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/truthordare](https://docs.apiverve.com/ref/truthordare?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
