# Patent Search API

Patent Search finds US patents granted since 1976 by keywords in the title and abstract, by owner, by inventor or by CPC classification, narrowed by grant year. Combine any of them: solid state battery patents owned by Toyota since 2020. Results come back newest first with number, title, grant date, owner and primary class, 25 per page. Updated weekly from USPTO.

[![npm version](https://img.shields.io/npm/v/@apiverve/patentsearch.svg)](https://www.npmjs.com/package/@apiverve/patentsearch)

This is a JavaScript wrapper for the [Patent Search API](https://apiverve.com/marketplace/patentsearch?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/patentsearch
```

Using yarn:
```shell
yarn add @apiverve/patentsearch
```

---

## Configuration

Before using the Patent Search API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Patent Search API documentation is found here: [https://docs.apiverve.com/ref/patentsearch](https://docs.apiverve.com/ref/patentsearch?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const patentsearchAPI = require('@apiverve/patentsearch');
const api = new patentsearchAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  q: "solid state battery",
  assignee: "Toyota",
  inventor: "Jane Smith",
  cpc: "H01M10",
  yearFrom: 2020,
  yearTo: 2026,
  limit: 10,
  page: 1
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  q: "solid state battery",
  assignee: "Toyota",
  inventor: "Jane Smith",
  cpc: "H01M10",
  yearFrom: 2020,
  yearTo: 2026,
  limit: 10,
  page: 1
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  q: "solid state battery",
  assignee: "Toyota",
  inventor: "Jane Smith",
  cpc: "H01M10",
  yearFrom: 2020,
  yearTo: 2026,
  limit: 10,
  page: 1
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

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

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
