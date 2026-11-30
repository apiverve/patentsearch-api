# Patent Search API - Dart/Flutter Client

Patent Search finds US patents granted since 1976 by keywords in the title and abstract, by owner, by inventor or by CPC classification, narrowed by grant year. Combine any of them: solid state battery patents owned by Toyota since 2020. Results come back newest first with number, title, grant date, owner and primary class, 25 per page. Updated weekly from USPTO.

[![pub package](https://img.shields.io/pub/v/apiverve_patentsearch.svg)](https://pub.dev/packages/apiverve_patentsearch)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Patent Search API](https://apiverve.com/marketplace/patentsearch?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_patentsearch: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_patentsearch/apiverve_patentsearch.dart';

void main() async {
  final client = PatentsearchClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'q': 'solid state battery',
      'assignee': 'Toyota',
      'inventor': 'Jane Smith',
      'cpc': 'H01M10',
      'yearFrom': 2020,
      'yearTo': 2026,
      'limit': 10,
      'page': 1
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
    "query": {
      "q": "solid state battery",
      "assignee": "Toyota",
      "inventor": null,
      "cpc": null,
      "yearFrom": null,
      "yearTo": null
    },
    "assigneeMatches": [
      {
        "name": "TOYOTA JIDOSHA KABUSHIKI KAISHA",
        "patents": 39463
      },
      {
        "name": "Toyota Motor Engineering & Manufacturing North America, Inc.",
        "patents": 4350
      },
      {
        "name": "KABUSHIKI KAISHA TOYOTA JIDOSHOKKI",
        "patents": 1883
      },
      {
        "name": "Toyota Jidosha Kogyo Kabushiki Kaisha",
        "patents": 1812
      },
      {
        "name": "TOYOTA BOSHOKU KABUSHIKI KAISHA",
        "patents": 1320
      }
    ],
    "ignoredTerms": [],
    "total": 316,
    "page": 1,
    "limit": 10,
    "pages": 32,
    "results": [
      {
        "patentNumber": "12811154",
        "title": "Battery electric vehicle comprising an electrode",
        "grantDate": "2026-11-24",
        "assignee": "TOYOTA JIDOSHA KABUSHIKI KAISHA",
        "primaryCpc": "H01M4/624"
      },
      {
        "patentNumber": "12794012",
        "title": "Sulfide solid electrolyte and solid state battery",
        "grantDate": "2026-11-10",
        "assignee": "TOYOTA JIDOSHA KABUSHIKI KAISHA",
        "primaryCpc": "H01M10/0562"
      },
      {
        "patentNumber": "12785140",
        "title": "Electrode for all-solid state battery",
        "grantDate": "2026-11-03",
        "assignee": "TOYOTA JIDOSHA KABUSHIKI KAISHA",
        "primaryCpc": "H01M10/0562"
      },
      {
        "patentNumber": "12785089",
        "title": "Electrode layer and all-solid state battery",
        "grantDate": "2026-11-03",
        "assignee": "TOYOTA JIDOSHA KABUSHIKI KAISHA",
        "primaryCpc": "H01M4/485"
      },
      {
        "patentNumber": "12785085",
        "title": "Electrode, all-solid-state battery, and method of producing electrode",
        "grantDate": "2026-11-03",
        "assignee": "TOYOTA JIDOSHA KABUSHIKI KAISHA",
        "primaryCpc": "H01M4/366"
      },
      {
        "patentNumber": "12770915",
        "title": "Solid-state battery and method for producing solid-state battery",
        "grantDate": "2026-10-20",
        "assignee": "TOYOTA JIDOSHA KABUSHIKI KAISHA",
        "primaryCpc": "H01M10/0562"
      },
      {
        "patentNumber": "12770862",
        "title": "Composite particle, positive electrode, all-solid-state battery, and method for producing composite particle",
        "grantDate": "2026-10-20",
        "assignee": "TOYOTA JIDOSHA KABUSHIKI KAISHA",
        "primaryCpc": "H01M4/366"
      },
      {
        "patentNumber": "12731815",
        "title": "All solid state battery",
        "grantDate": "2026-09-08",
        "assignee": "TOYOTA JIDOSHA KABUSHIKI KAISHA",
        "primaryCpc": "H01M10/0562"
      },
      {
        "patentNumber": "12731781",
        "title": "Electrode and all-solid-state battery",
        "grantDate": "2026-09-08",
        "assignee": "TOYOTA JIDOSHA KABUSHIKI KAISHA",
        "primaryCpc": "H01M4/362"
      },
      {
        "patentNumber": "12731780",
        "title": "Electrode and all-solid-state battery",
        "grantDate": "2026-09-08",
        "assignee": "TOYOTA JIDOSHA KABUSHIKI KAISHA",
        "primaryCpc": "H01M4/362"
      }
    ],
    "dataAsOf": {
      "patents": "2026-11-24",
      "maintenanceFees": "2026-11-23"
    }
  }
}
```

## API Reference

- **API Home:** [Patent Search API](https://apiverve.com/marketplace/patentsearch?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/patentsearch](https://docs.apiverve.com/ref/patentsearch?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
