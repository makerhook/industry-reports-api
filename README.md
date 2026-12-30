<p align="center">
  <a href="https://makerhook.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=industry-reports-api"><img src="images/banner.png" alt="Industry Reports API by Makerhook" width="100%"></a>
</p>

# Industry Reports API

[![No API key](https://img.shields.io/badge/Makerhook-No%20API%20key%20needed-111827)](https://makerhook.com?utm_source=github&utm_medium=referral&utm_campaign=industry-reports-api) [![API docs](https://img.shields.io/badge/Docs-API%20reference-0EA5E9)](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=industry-reports-api) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Makerhook Industry Reports API** gives the sectors and sub-sectors of the catalogue, the report types, and the reports of each sector, newest first.

- **List Sectors and Sub-Sectors** — All sectors, parents first.
- **List Report Types** — All report types.
- **List the Newest Reports of a Sector** — Search published and forthcoming reports.

Use it to follow the publications of a sector, to build a filterable list of studies or to map the coverage of an industry.

| Endpoint | Request | Cost |
|---|---|---|
| [List Sectors and Sub-Sectors](#list-sectors-and-sub-sectors) | `GET /v1/sectors` | Free |
| [List Report Types](#list-report-types) | `GET /v1/report-types` | Free |
| [List the Newest Reports of a Sector](#list-the-newest-reports-of-a-sector) | `GET /v1/reports` | Free |

## Table of contents

- [How it works](#how-it-works)
- [List Sectors and Sub-Sectors](#list-sectors-and-sub-sectors)
- [List Report Types](#list-report-types)
- [List the Newest Reports of a Sector](#list-the-newest-reports-of-a-sector)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Use cases](#use-cases)
- [Why Makerhook?](#why-makerhook)
- [FAQ](#faq)
- [Related repositories](#related-repositories)
- [Support](#support)

## How it works

1. **No account needed**: every route of this repository is public.
2. **Call `https://api.makerhook.com`** directly, without any key.
3. **Use the result** in your app, or give the same data to your AI assistant with the [MCP server](https://makerhook.com/en/api-mcp?utm_source=github&utm_medium=referral&utm_campaign=industry-reports-api).

```bash
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

## List Sectors and Sub-Sectors

All sectors, parents first. The slug is the value of the sector filter.

`GET https://api.makerhook.com/v1/sectors` · **Free** · [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=industry-reports-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `lang` | query | string (`en`, `fr`) | — | Language of names, titles and page addresses. |

### Python example

```python
import requests

response = requests.get(
    "https://api.makerhook.com/v1/sectors",
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type ListSectorsAndSubSectors = {
  data?: {
    slug?: string;
    name?: string;
    parent?: string;
    report_count?: number;
    url?: string;
  }[];
  lang?: string;
};

const response = await fetch("https://api.makerhook.com/v1/sectors");
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ListSectorsAndSubSectors;
console.log(data);
```

### Output example

Real API response of 28 December 2026, abridged.

```json
{
  "data": [
    {
      "slug": "agroalimentaire",
      "name": "Food and beverages",
      "parent": null,
      "report_count": 12,
      "url": "https://makerhook.com/en/catalogue/sectors/food-beverages"
    },
    {
      "slug": "agroalimentaire-produits-transformes",
      "name": "Processed food",
      "parent": "agroalimentaire",
      "report_count": 6,
      "url": "https://makerhook.com/en/catalogue/sectors/food-beverages-processed-food"
    },
    {
      "slug": "agroalimentaire-boissons",
      "name": "Beverages",
      "parent": "agroalimentaire",
      "report_count": 5,
      "url": "https://makerhook.com/en/catalogue/sectors/food-beverages-drinks"
    }
  ],
  "lang": "en"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `data[]` | object[] |  |
| `data[].slug` | string | Value for the sector filter. |
| `data[].name` | string |  |
| `data[].parent` | string | Slug of the parent sector, or null at the top level. |
| `data[].report_count` | integer | Reports in this sector and its sub-sectors. |
| `data[].url` | string |  |
| `lang` | string |  |

## List Report Types

All report types. The code is the value of the type filter.

`GET https://api.makerhook.com/v1/report-types` · **Free** · [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=industry-reports-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `lang` | query | string (`en`, `fr`) | — | Language of names, titles and page addresses. |

### Python example

```python
import requests

response = requests.get(
    "https://api.makerhook.com/v1/report-types",
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type ListReportTypes = {
  data?: {
    code?: string;
    name?: string;
    report_count?: number;
    url?: string;
  }[];
  lang?: string;
};

const response = await fetch("https://api.makerhook.com/v1/report-types");
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ListReportTypes;
console.log(data);
```

### Output example

Real API response of 28 December 2026, abridged.

```json
{
  "data": [
    {
      "code": "profil-entreprise",
      "name": "Company profile",
      "report_count": 133,
      "url": "https://makerhook.com/en/report-types/company-profile"
    },
    {
      "code": "marche-france",
      "name": "French market",
      "report_count": 11,
      "url": "https://makerhook.com/en/report-types/french-market"
    },
    {
      "code": "marche-monde",
      "name": "Global market",
      "report_count": 1,
      "url": "https://makerhook.com/en/report-types/global-market"
    },
    {
      "code": "focus-marche",
      "name": "Thematic market analysis",
      "report_count": 3,
      "url": "https://makerhook.com/en/report-types/market-focus"
    }
  ],
  "lang": "en"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `data[]` | object[] |  |
| `data[].code` | string | Value for the type filter. |
| `data[].name` | string |  |
| `data[].report_count` | integer |  |
| `data[].url` | string |  |
| `lang` | string |  |

## List the Newest Reports of a Sector

Search published and forthcoming reports. All filters are optional and combined; several values of one filter mean any of them.

`GET https://api.makerhook.com/v1/reports` · **Free** · [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=industry-reports-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `q` | query | string | — | Words to find in titles, companies, sectors and report types, in English or French. All words must match. |
| `sector` | query | string | — | One sector, or up to 10 separated by commas (any of them). Values: slugs from /v1/sectors; a sector includes its sub-sectors. |
| `type` | query | string | — | One type, or up to 10 separated by commas (any of them). Values: codes from /v1/report-types. |
| `company` | query | string | — | One company, or up to 10 separated by commas (any of them). Values: slugs from /v1/companies. |
| `language` | query | string (`en`, `fr`) | — | Only reports available in this language. |
| `sort` | query | string (`relevance`, `newest`, `oldest`, `price_asc`, `price_desc`, `title_asc`) | — | Sort order. By default, relevance when q is given and newest otherwise. |
| `page` | query | integer | — | Page number, from 1. A page past the last one is empty. |
| `per_page` | query | integer | — | Results per page. |
| `lang` | query | string (`en`, `fr`) | — | Language of names, titles and page addresses. |

### Python example

```python
import requests

response = requests.get(
    "https://api.makerhook.com/v1/reports",
    params={
        "sector": "numerique-telecoms",
        "sort": "newest",
        "per_page": "10",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type ListTheNewestReportsOfASector = {
  data?: {
    slug?: string;
    title?: string;
    subtitle?: string;
    type?: {
      code?: string;
      name?: string;
    };
    sectors?: {
      slug?: string;
      name?: string;
    }[];
    companies?: {
      slug?: string;
      name?: string;
    }[];
    languages?: string[];
    pages?: {
      en?: number;
      fr?: number;
    };
    publication_month?: string;
    forthcoming?: boolean;
    expected_date?: string;
    price?: {
      amount?: number;
      currency?: string;
      tax_included?: boolean;
      is_starting_price?: boolean;
    };
    cover?: {
      url?: string;
      width?: number;
      height?: number;
    };
    url?: string;
  }[];
  pagination?: {
    page?: number;
    per_page?: number;
    total?: number;
    total_pages?: number;
  };
  lang?: string;
};

const params = new URLSearchParams({
  "sector": "numerique-telecoms",
  "sort": "newest",
  "per_page": "10",
});

const response = await fetch(`https://api.makerhook.com/v1/reports?${params}`);
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ListTheNewestReportsOfASector;
console.log(data);
```

### Output example

Real API response of 28 December 2026, abridged.

```json
{
  "data": [
    {
      "slug": "software-publishing-french-market",
      "title": "Software publishing in France",
      "subtitle": "Sales of licences, subscriptions and maintenance by publishers in France: 2026 estimate, 2027-2028 forecasts",
      "type": {
        "code": "marche-france",
        "name": "French market"
      },
      "sectors": [
        {
          "slug": "numerique-telecoms",
          "name": "Digital, software and telecoms"
        }
      ],
      "companies": [],
      "languages": [
        "fr",
        "en"
      ],
      "pages": {
        "en": 98,
        "fr": 100
      },
      "publication_month": "2026-12",
      "forthcoming": false,
      "expected_date": null,
      "price": {
        "amount": 690,
        "currency": "EUR",
        "tax_included": false,
        "is_starting_price": true
      },
      "cover": {
        "url": "https://files.makerhook.com/makerhook-public/MFR-NUM-LOGI-2612-W/en/cover-240-01MAWGXM2J503BX6MKQ124S8RF.webp",
        "width": 240,
        "height": 339
      },
      "url": "https://makerhook.com/en/reports/software-publishing-french-market"
    }
  ],
  "pagination": {
    "page": 1,
    "per_page": 1,
    "total": 25,
    "total_pages": 25
  },
  "lang": "en"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `data[]` | object[] |  |
| `data[].slug` | string | Stable identifier of the report. |
| `data[].title` | string |  |
| `data[].subtitle` | string |  |
| `data[].type` | object | Report type. |
| `data[].sectors[]` | object[] | Most specific sectors of the report. |
| `data[].companies[]` | object[] | Companies the report is about. |
| `data[].languages` | string[] | Languages in which the report is available. |
| `data[].pages` | object | Number of pages, by language of the report. |
| `data[].publication_month` | string | Publication month, YYYY-MM. Null for a forthcoming report. |
| `data[].forthcoming` | boolean | True while the report is announced but not yet published. |
| `data[].expected_date` | string | Expected publication date (YYYY-MM-DD) of a forthcoming report. |
| `data[].price` | object |  |
| `data[].cover` | object | Cover image, or null. |
| `data[].url` | string | Page of the report on the website, in the requested language. |
| `pagination` | object |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total` | integer |  |
| `pagination.total_pages` | integer | 0 when nothing matches. |
| `lang` | string |  |

## Code examples in other languages

Ready-to-run examples live in [`examples/`](examples); none of them needs an API key.

| Language | `list-sectors` | `list-report-types` | `sector-reports` |
|---|---|---|---|
| cURL (Bash) | [list_sectors.sh](examples/curl/list_sectors.sh) | [list_report_types.sh](examples/curl/list_report_types.sh) | [sector_reports.sh](examples/curl/sector_reports.sh) |
| PHP | [list_sectors.php](examples/php/list_sectors.php) | [list_report_types.php](examples/php/list_report_types.php) | [sector_reports.php](examples/php/sector_reports.php) |
| C# | [ListSectors.cs](examples/csharp/ListSectors.cs) | [ListReportTypes.cs](examples/csharp/ListReportTypes.cs) | [SectorReports.cs](examples/csharp/SectorReports.cs) |
| Go | [list_sectors.go](examples/go/list_sectors.go) | [list_report_types.go](examples/go/list_report_types.go) | [sector_reports.go](examples/go/sector_reports.go) |
| Java | [ListSectorsExample.java](examples/java/ListSectorsExample.java) | [ListReportTypesExample.java](examples/java/ListReportTypesExample.java) | [SectorReportsExample.java](examples/java/SectorReportsExample.java) |
| Ruby | [list_sectors.rb](examples/ruby/list_sectors.rb) | [list_report_types.rb](examples/ruby/list_report_types.rb) | [sector_reports.rb](examples/ruby/sector_reports.rb) |
| Node.js | [list_sectors.mjs](examples/nodejs/list_sectors.mjs) | [list_report_types.mjs](examples/nodejs/list_report_types.mjs) | [sector_reports.mjs](examples/nodejs/sector_reports.mjs) |

## Use cases

- **Sector watch** — Check a sector regularly and spot the reports just published.
- **Filterable catalogues** — Build menus from the sectors and report types, with the number of reports in each.
- **Coverage mapping** — See which industries and which kinds of studies are available.

## Why Makerhook?

- **Start without a key** — reports, sectors, report types and companies are public: copy an example and run it.
- **Sourced figures** — reports are based on public sources, cited under every table and chart; Makerhook's own calculations are marked.
- **English and French** — each report exists in both languages, with the same structure and the same figures.
- **Your reports, by API** — the text and tables of the reports bought as “PDF + sources” can be searched and read with your account's key.
- **Same data in your AI assistant** — the hosted MCP server gives Claude, ChatGPT, Cursor and others the same catalogue.
- **Copy-paste examples** — Python and TypeScript in each README, 7 more languages in `examples/`.

## FAQ

### Do I need an API key?

No. The public catalogue (reports, sectors, report types and companies) is open and needs no key or account. Only the routes under `/v1/account`, which read the reports you bought, need `Authorization: Bearer YOUR_API_KEY`.

### How much does it cost?

Reading the public catalogue is free. The API doesn't use credits. Reports are bought on the site, at the price shown on each report page, excluding VAT. See [Makerhook pricing](https://makerhook.com/en/offers?utm_source=github&utm_medium=referral&utm_campaign=industry-reports-api).

### How are sectors organised?

On two levels: a sub-sector gives its parent's slug in `parent`, which is null for a main sector.

### Which value do I send as a filter?

The `slug` of a sector as `sector`, and the `code` of a report type as `type`. They are the same in both languages.

### In which languages are the reports?

English and French. The `lang` or `language` parameter chooses the language of the response when the route has one.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.


## Related repositories

- [Market Research API](https://github.com/makerhook/market-research-api)
- [Company Profiles API](https://github.com/makerhook/company-profiles-api)
- [Market Report Data API](https://github.com/makerhook/market-report-data-api)
- [Research Report Search API](https://github.com/makerhook/research-report-search-api)
- [All Makerhook repositories](https://github.com/makerhook)

## Support

- 📚 Read the [API reference](https://makerhook.com/en/api-mcp/reference?utm_source=github&utm_medium=referral&utm_campaign=industry-reports-api).
- ✉️ Write to [contact@makerhook.com](mailto:contact@makerhook.com).
- 🔑 [Get an API key](https://makerhook.com/en/account?utm_source=github&utm_medium=referral&utm_campaign=industry-reports-api) for the routes under your account.

---

<p align="center">
  <a href="https://makerhook.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=industry-reports-api">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Makerhook" height="28">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://makerhook.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=industry-reports-api">Makerhook</a>. Examples are released under the MIT license.</sub>
</p>
