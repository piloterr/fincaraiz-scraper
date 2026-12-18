<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Fincaraíz Scraper API by Piloterr – scrape Fincaraíz data as JSON" width="100%"></a>
</p>

# Fincaraíz Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Fincaraíz Scraper API** lets you extract public data from Fincaraíz as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Fincaraíz Property API** — Read one apartment for sale on Fincaraíz from its listing URL, including price, area, rooms, and the seller.
- **Fincaraíz Search API** — List apartments for sale on Fincaraíz.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Fincaraíz Property API](#fincaraíz-property-api) | `/v2/fincaraiz/property` | 100 | Read one apartment for sale on Fincaraíz from its listing URL, including price, area, rooms, and the seller. |
| [Fincaraíz Search API](#fincaraíz-search-api) | `/v2/fincaraiz/search` | 100 | List apartments for sale on Fincaraíz. Pass a keyword or a search URL and get price, area, and the next page. |

## Table of contents

- [How it works](#how-it-works)
- [Fincaraíz Property API](#fincaraíz-property-api)
- [Fincaraíz Search API](#fincaraíz-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Fincaraíz Property API

Read one apartment for sale on Fincaraíz from its listing URL, including price, area, rooms, and the seller.

`GET | POST https://api.piloterr.com/v2/fincaraiz/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Fincaraíz property URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/fincaraiz/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.fincaraiz.com.co/apartamento-en-venta-en-loma-del-esmeraldal-envigado/194448665",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type FincarazProperty = {
  id?: string;
  url?: string;
  city?: string;
  floor?: number;
  image?: string;
  price?: number;
  title?: string;
  images?: string[];
  region?: string;
  address?: string;
  area_m2?: number;
  stratum?: number;
  bedrooms?: number;
  latitude?: number;
  location?: string;
  bathrooms?: number;
  longitude?: number;
  posted_at?: string;
  updated_at?: string;
  description?: string;
  seller_name?: string;
  price_display?: string;
  property_type?: string;
  operation_type?: string;
  parking_spaces?: number;
};

const params = new URLSearchParams({
  "query": "https://www.fincaraiz.com.co/apartamento-en-venta-en-loma-del-esmeraldal-envigado/194448665",
});

const response = await fetch(`https://api.piloterr.com/v2/fincaraiz/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as FincarazProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/fincaraiz/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.fincaraiz.com.co/apartamento-en-venta-en-loma-del-esmeraldal-envigado/194448665"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "194448665",
  "url": "https://www.fincaraiz.com.co/apartamento-en-venta-en-loma-del-esmeraldal-envigado/194448665",
  "city": "Envigado",
  "floor": 6,
  "image": "https://cdn2.infocasas.com.uy/repo/img/6adb9e02987cb_infocdn__dlkh21wtc6rrb8uzivh7kjqnpf1x0kdxqhxhcnasjpg.jpg",
  "price": 800000000,
  "title": "Apartamento en Venta en Loma del Esmeraldal, Envigado",
  "images": [
    "https://cdn2.infocasas.com.uy/repo/img/6adb9e02987cb_infocdn__dlkh21wtc6rrb8uzivh7kjqnpf1x0kdxqhxhcnasjpg.jpg",
    "https://cdn2.infocasas.com.uy/repo/img/6adb9e0317861_infocdn__8nljvg0alzwuo1dsj7oll1c6r1e2neacdffraalqjpg.jpg"
  ],
  "region": "Antioquia",
  "address": "Cumbres Condominio, Carrera 27B, Loma Del Esmeraldal, Envigado, Antioquia, Colombia",
  "area_m2": 86,
  "stratum": 5,
  "bedrooms": 3,
  "latitude": 6.1678443,
  "location": "Loma del Esmeraldal, Envigado, Antioquia",
  "bathrooms": 2,
  "longitude": -75.5726518,
  "posted_at": "2026-10-23",
  "updated_at": "2026-11-16",
  "description": "Hermoso apartamento en Envigado, Loma del Chocho, Estrato 5, Unidad cerrada, Seguridad 24/7. A 10 mins del Poblado, cerca a Centros comer…",
  "seller_name": "example",
  "price_display": "$ 800.000.000",
  "property_type": "Apartamento",
  "operation_type": "Venta",
  "parking_spaces": 1
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `city` | string |  |
| `floor` | integer |  |
| `image` | string |  |
| `price` | integer |  |
| `title` | string |  |
| `images` | string[] |  |
| `region` | string |  |
| `address` | string |  |
| `area_m2` | integer |  |
| `stratum` | integer |  |
| `bedrooms` | integer |  |
| `latitude` | number |  |
| `location` | string |  |
| `bathrooms` | integer |  |
| `longitude` | number |  |
| `posted_at` | string |  |
| `updated_at` | string |  |
| `description` | string |  |
| `seller_name` | string |  |
| `price_display` | string |  |
| `property_type` | string |  |
| `operation_type` | string |  |
| `parking_spaces` | integer |  |

## Fincaraíz Search API

List apartments for sale on Fincaraíz. Pass a keyword or a search URL and get price, area, and the next page.

`GET | POST https://api.piloterr.com/v2/fincaraiz/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a Fincaraíz search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/fincaraiz/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "apartamentos",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type FincarazSearch = {
  results?: {
    id?: string;
    url?: string;
    image?: string;
    price?: number;
    title?: string;
    area_m2?: number;
    bedrooms?: number;
    location?: string;
    bathrooms?: number;
    price_display?: string;
    property_type?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "apartamentos",
});

const response = await fetch(`https://api.piloterr.com/v2/fincaraiz/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as FincarazSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/fincaraiz/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "apartamentos"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "194448665",
      "url": "https://www.fincaraiz.com.co/apartamento-en-venta-en-loma-del-esmeraldal-envigado/194448665",
      "image": "https://cdn2.infocasas.com.uy/repo/img/6adb9e02987cb_infocdn__dlkh21wtc6rrb8uzivh7kjqnpf1x0kdxqhxhcnasjpg.jpg",
      "price": 800000000,
      "title": "Apartamento en Venta en Loma del Esmeraldal, Envigado",
      "area_m2": 86,
      "bedrooms": 3,
      "location": "Loma del Esmeraldal, Envigado, Antioquia",
      "bathrooms": 2,
      "price_display": "$ 800.000.000",
      "property_type": "Apartamento"
    }
  ],
  "pagination": {
    "next": "https://www.fincaraiz.com.co/venta/apartamentos/pagina2",
    "page": 1,
    "per_page": 21,
    "total_pages": 4117,
    "total_results": 86446
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].title` | string |  |
| `results[].area_m2` | integer |  |
| `results[].bedrooms` | integer |  |
| `results[].location` | string |  |
| `results[].bathrooms` | integer |  |
| `results[].price_display` | string |  |
| `results[].property_type` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Property | Search |
|---|---|---|
| cURL (Bash) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Fincaraíz plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Fincaraíz?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/fincaraiz/property` **100**, `/v2/fincaraiz/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Fincaraíz API return?

Each endpoint returns structured JSON: **Fincaraíz Property** — `id`, `url`, `city`, `floor`, `image`, `price`; **Fincaraíz Search** — `results[]`, `results[].id`, `results[].url`, `results[].image`, `results[].price`, `results[].title`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Fincaraíz is a trademark of its respective owner. This repository is not affiliated with or endorsed by Fincaraíz. Examples are released under the MIT license.</sub>
