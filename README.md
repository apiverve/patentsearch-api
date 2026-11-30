# [Patent Search API](https://apiverve.com/marketplace/patentsearch?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

Patent Search finds US patents granted since 1976 by keywords in the title and abstract, by owner, by inventor or by CPC classification, narrowed by grant year. Combine any of them: solid state battery patents owned by Toyota since 2020. Results come back newest first with number, title, grant date, owner and primary class, 25 per page. Updated weekly from USPTO.

The Patent Search API provides a simple, reliable way to integrate patent search functionality into your applications. Built for developers who need production-ready patent search capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/patentsearch?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/patentsearch?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/patentsearch)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.PatentSearch)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-patentsearch/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_patentsearch)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/patentsearch)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_patentsearch)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callPatentSearchAPI() {
    try {
        const params = new URLSearchParams({
            q: 'solid state battery',
            assignee: 'Toyota',
            inventor: 'Jane Smith',
            cpc: 'H01M10',
            yearFrom: 2020,
            yearTo: 2026,
            limit: 10,
            page: 1
        });

        const response = await fetch(`https://api.apiverve.com/v1/patentsearch?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callPatentSearchAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/patentsearch?q=solid%20state%20battery&assignee=Toyota&inventor=Jane%20Smith&cpc=H01M10&yearFrom=2020&yearTo=2026&limit=10&page=1" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/patentsearch
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/patentsearch) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.PatentSearch
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.PatentSearch) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-patentsearch
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-patentsearch/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_patentsearch
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_patentsearch) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/patentsearch
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/patentsearch) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_patentsearch
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_patentsearch) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:patentsearch-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/patentsearch-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [Patent Search API](https://apiverve.com/marketplace/patentsearch?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/patentsearch](https://docs.apiverve.com/ref/patentsearch)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The Patent Search API is commonly used for:

- **Web Applications** - Add patent search features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with patent search capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the Patent Search API:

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

---

## Support & Community

- 🏠 **API Home**: [Patent Search API](https://apiverve.com/marketplace/patentsearch?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
