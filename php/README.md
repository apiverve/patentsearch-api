# Patent Search API - PHP Package

Patent Search finds US patents granted since 1976 by keywords in the title and abstract, by owner, by inventor or by CPC classification, narrowed by grant year. Combine any of them: solid state battery patents owned by Toyota since 2020. Results come back newest first with number, title, grant date, owner and primary class, 25 per page. Updated weekly from USPTO.

## Installation

Install via Composer:

```bash
composer require apiverve/patentsearch
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Patentsearch\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'q' => 'solid state battery',
    'assignee' => 'Toyota',
    'inventor' => 'Jane Smith',
    'cpc' => 'H01M10',
    'yearFrom' => 2020,
    'yearTo' => 2026,
    'limit' => 10,
    'page' => 1
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Patentsearch\Client;
use APIVerve\Patentsearch\Exceptions\APIException;
use APIVerve\Patentsearch\Exceptions\ValidationException;

try {
    $response = $client->execute(['q' => 'solid state battery', 'assignee' => 'Toyota', 'inventor' => 'Jane Smith', 'cpc' => 'H01M10', 'yearFrom' => 2020, 'yearTo' => 2026, 'limit' => 10, 'page' => 1]);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/patentsearch?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/patentsearch?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/patentsearch?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
