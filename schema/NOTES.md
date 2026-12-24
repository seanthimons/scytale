# CIPHER data API reference

Observed 2026-12-18 at [UL Chemical Insights](https://apps.chemicalinsights.ul.org/cipher/about).
The public web client defines 83 distinct method and path pairs on
`https://api.chemicalinsights.ul.org`. The [hand-authored OpenAPI 3.1 file](openapi.json)
covers the 65 that returned HTTP 200 (64 GET, one POST). The [other 18](#routes-outside-the-contract)
remain here for comparison. This inventory covers the client's data service.
It cannot establish the full set of routes on the server.

UL's [data platform record](https://doi.org/10.60752/102376.35297437) lists
March 2027 for the API release and offers downloadable DuckDB files for bulk work.
No publisher-supplied OpenAPI file was located. The requests below worked without
credentials. Authentication requirements, rate limits and future compatibility
are undocumented. CIPHER lists [cipher@ul.org](mailto:cipher@ul.org) for questions.

For sample-level measurements, source dictionaries and reproducible snapshots,
see [bulk and remote data access](DATA-ACCESS.md). The guide includes a tested
R query and a comparison with the live sample summary.

## Try a lookup

Search by CAS RN, then use the returned `cichemId` to look up the chemical.
The example uses bisphenol A. Review all matches before choosing an ID.
For example, an exact search for `50-00-0` also returned a formaldehyde solution.

```sh
base=https://api.chemicalinsights.ul.org
curl -fsS "$base/chemical/search/equal/80-05-7?projection=standard"
curl -fsS "$base/chemical/details/search/by-cichem-id/CICHEM000201822?projection=full"
curl -fsS "$base/hazard/assessments/search/by-cichem-id/CICHEM000201822?projection=detail"
```

- Replace each path placeholder with a single URL-encoded segment. The UI searches
  names, CAS RNs, DTXSIDs, InChIKeys and CICHEM IDs, starting at three characters.
- Search results put matches in `data`. Use `cichemId` for chemical lookups and
  `cicompId` from details for compound lookups. Keep the prefix and leading zeroes.
- For collections, pass the catalog's `collectionId`. For example, the collection
  `CIEXPO-Use: elasticizer` had `id` 350 and `collectionId` 856. Using 350 for
  the metadata lookup returned HTTP 200 with an empty body.
- The integration request takes a nested array of collection IDs, one array per
  group. The single-group example returned one row for mica. The combination
  rules for multiple groups were not tested.

```sh
curl -fsS "$base/chemical/collection/chemicals/integrate" \
  -H 'Content-Type: application/json' --data '{"collections":[[856]]}'
```

## Reading the tables

Append `?projection=<value>` using one of the listed values. “Omitted” means the
client sent no projection. The image request uses `?type=png`. Each response
column describes the top level of the JSON, except for the PNG image. Empty
arrays are possible. For large results see [sampling limits](#sources-and-limits).

### Chemistry

| Method and path | Purpose | Projection or option | Response |
|---|---|---|---|
| `GET /chemical/details/search/by-cichem-id/{cichemId}` | Look up chemical details by CICHEM ID | `standard`, `full` | Object with `data[]` |
| `GET /chemical/details/search/by-cicomp-id/{cicompId}` | Look up chemical details by CICOMP ID | `standard`, `full` | Object with `data[]` |
| `GET /chemical/identifier-types` | List identifier types | omitted | Array |
| `GET /chemical/identifiers/search/by-cichem-id/{cichemId}` | Retrieve a chemical's identifiers and synonyms | `header`, `synonyms`, `full` | Array |
| `GET /chemical/image/by-cichem-id/{cichemId}` | Download the chemical structure as a PNG | `type=png` | PNG |
| `GET /chemical/properties/search/by-cichem-id/{cichemId}` | Retrieve chemical properties | `cipher-chem-props` | Array |
| `GET /chemical/qc-level` | List quality control levels | omitted | Array |
| `GET /chemical/search/contain/{query}` | Search for a substring in chemical names or identifiers | `standard`, `full` | Object with `data[]` |
| `GET /chemical/search/equal/{query}` | Search for an exact chemical name or identifier | `standard`, `full` | Object with `data[]` |
| `GET /chemical/search/start-with/{query}` | Search for a chemical name or identifier by prefix | `standard`, `full` | Object with `data[]` |

### Collections

| Method and path | Purpose | Projection or option | Response |
|---|---|---|---|
| `GET /chemical/collection/chemicals/search/by-cichem-id/{cichemId}` | List collection memberships for a chemical | `chemicaldetails`, `full`, `cipher-chm-cols`, `cipher-chm-cols-histo`, `cipher-exp-cols`, `cipher-exp-cols-histo`, `cipher-hzd-cols`, `cipher-hzd-cols-histo`, `cipher-tk-cols`, `cipher-tk-cols-histo` | Array |
| `GET /chemical/collection/chemicals/search/by-collection-id/{collectionId}` | List chemicals in a collection | `chemicaldetails`, `full` | Array |
| `GET /chemical/collections` | Browse the collection catalog, counts and chart data | `standard`, `full`, `cipher-chm-cols`, `cipher-chm-cols-histo`, `cipher-exp-cols`, `cipher-exp-cols-histo`, `cipher-hzd-cols`, `cipher-hzd-cols-histo`, `cipher-hzd-thmb`, `cipher-tk-cols`, `cipher-tk-cols-histo`, `cipher-exp-thmb`, `cipher-tk-thmb` | Array |
| `GET /chemical/collections/search/by-id/{collectionId}` | Look up a collection by its collection ID | `full`, `name` | Object |
| `GET /chemical/collections/search/by-name/{name}` | Look up a collection by name | `full`, `name` | Object |
| `POST /chemical/collection/chemicals/integrate` | Combine groups of chemical collections | JSON body | Array |

### Exposure

| Method and path | Purpose | Projection or option | Response |
|---|---|---|---|
| `GET /exposure/emission/predicted/search/by-cichem-id/{cichemId}` | Retrieve predicted emissions | omitted, `detail`, `cipher-emission-summary` | Array |
| `GET /exposure/emission/production-use/search/by-cichem-id/{cichemId}` | Retrieve production and use data | omitted, `detail`, `cipher-emission-summary`, `cipher-prod-vol` | Array |
| `GET /exposure/emission/search/by-cichem-id/{cichemId}` | Retrieve emission records | omitted, `detail`, `cipher-emission-summary` | Array |
| `GET /exposure/intake/inferences/search/by-cichem-id/{cichemId}` | Retrieve intake inferences | `compact` | Array |
| `GET /exposure/intake/pathways/search/by-cichem-id/{cichemId}` | Retrieve exposure pathways | `compact` | Object with `data[]` |
| `GET /exposure/intake/predictions` | Retrieve the SEEM3 consensus distribution | `seem3-consensus-histo` | Array (sample) |
| `GET /exposure/intake/predictions/search/by-cichem-id/{cichemId}` | Retrieve intake predictions and pathway estimates | `detail`, `seem3-consensus-path-tiles` | Array |
| `GET /exposure/intake/search/by-cichem-id/{cichemId}` | Retrieve the intake overview | omitted | Array |
| `GET /exposure/media` | List exposure media | omitted | Array |
| `GET /exposure/media/sample-summary/search/by-cichem-id/{cichemId}` | Retrieve sample summaries by medium | omitted, `detail`, `cipher-smpl-smry-plot` | Array |
| `GET /exposure/media/search/by-cichem-id/{cichemId}` | List exposure media for a chemical | omitted | Array |
| `GET /exposure/media/study-detections/search/by-cichem-id/{cichemId}` | Retrieve study detections and population groupings | omitted, `detail`, `cipher-grp-pop-by-source`, `cipher-grp-pop-by-country` | Array |
| `GET /exposure/use/cdr/consumer/search/by-cichem-id/{cichemId}` | Retrieve consumer Chemical Data Reporting records | omitted | Array |
| `GET /exposure/use/cdr/consumer/summary/search/by-cichem-id/{cichemId}` | Summarize consumer Chemical Data Reporting records | omitted | Array |
| `GET /exposure/use/cdr/industrial/search/by-cichem-id/{cichemId}` | Retrieve industrial Chemical Data Reporting records | omitted | Array |
| `GET /exposure/use/cdr/industrial/summary/search/by-cichem-id/{cichemId}` | Summarize industrial Chemical Data Reporting records | omitted | Array |
| `GET /exposure/use/functional/collected/search/by-cichem-id/{cichemId}` | Retrieve reported functional uses | omitted | Array |
| `GET /exposure/use/functional/predicted/search/by-cichem-id/{cichemId}` | Retrieve predicted functional uses | omitted | Array |
| `GET /exposure/use/list-presence/search/by-cichem-id/{cichemId}` | Retrieve chemical list occurrences | omitted | Array |
| `GET /exposure/use/product/category/search/by-cichem-id/{cichemId}` | Retrieve product categories | omitted | Array |
| `GET /exposure/use/product/composition/search/by-cichem-id/{cichemId}` | Retrieve product composition records | omitted | Array |
| `GET /exposure/use/search/by-cichem-id/{cichemId}` | Retrieve the chemical use overview | omitted | Array |

### Toxicokinetics

| Method and path | Purpose | Projection or option | Response |
|---|---|---|---|
| `GET /exposure/ivive/chemicals/search/by-cichem-id/{cichemId}` | Retrieve chemical inputs for in vitro to in vivo extrapolation | `cipher-ivive-chemicals` | Array |
| `GET /exposure/ivive/httk/search/by-cichem-id/{cichemId}` | Retrieve high-throughput toxicokinetics data | `standard` | Array |
| `GET /exposure/ivive/invitrotk/search/by-cichem-id/{cichemId}` | Retrieve in vitro toxicokinetics data | `standard` | Array |
| `GET /exposure/ivive/invivo/search/by-cichem-id/{cichemId}` | Retrieve in vivo toxicokinetics data | `standard` | Array |
| `GET /exposure/ivive/search/by-cichem-id/{cichemId}` | Retrieve in vitro to in vivo extrapolation results | `standard` | Array |
| `GET /exposure/ivive/tk/exec-summary/search/by-cichem-id/{cichemId}` | Retrieve the toxicokinetics summary | omitted | Array |

### Hazard

| Method and path | Purpose | Projection or option | Response |
|---|---|---|---|
| `GET /hazard/assessments/search/by-cichem-id/{cichemId}` | Retrieve hazard assessments and cancer potency estimates | `cipher-exec-summary`, `noncancer-assessments`, `assessments-cancer-potency`, `detail` | Object with `data[]` |
| `GET /hazard/carcinogenic-classifications/search/by-cichem-id/{cichemId}` | Retrieve carcinogenicity classifications | omitted | Object with `data[]` |
| `GET /hazard/in-vivo/summaries/search/by-cichem-id/{cichemId}` | Retrieve in vivo study summaries by outcome | `cipher-exec-summary`, `detail`, `in-vivo-human`, `in-vivo-dose-response`, `in-vivo-endocrine-screening`, `in-vivo-mortality-response` | Object with `data[]` |
| `GET /hazard/models/catmos/search/by-cichem-id/{cichemId}` | Retrieve CATMoS model predictions | `cipher-catmos` | Array |
| `GET /hazard/models/compara/search/by-cichem-id/{cichemId}` | Retrieve CoMPARA model predictions | `cipher-compara` | Array |
| `GET /hazard/models/exec-summary/search/by-cichem-id/{cichemId}` | Retrieve the hazard model summary | omitted | Array |
| `GET /hazard/models/toxcast/ar/search/by-cichem-id/{cichemId}` | Retrieve ToxCast androgen receptor model results | `cipher-toxcast-ar` | Array |
| `GET /hazard/models/toxcast/er/search/by-cichem-id/{cichemId}` | Retrieve ToxCast estrogen receptor model results | `cipher-toxcast-er` | Array |
| `GET /hazard/profiling/htpp/category/search/by-cichem-id/{cichemId}` | Retrieve high-throughput phenotypic profiling categories | `summary`, `detail` | Array |
| `GET /hazard/profiling/htpp/feature/search/by-cichem-id/{cichemId}` | Retrieve high-throughput phenotypic profiling features | `detail`, `cipher-htpp-feature` | Array |
| `GET /hazard/profiling/htpp/pod/search/by-cichem-id/{cichemId}` | Retrieve phenotypic profiling points of departure | `detail`, `cipher-pod` | Array |
| `GET /hazard/profiling/httr/pod/search/by-cichem-id/{cichemId}` | Retrieve transcriptomic points of departure | `detail`, `cipher-httr-pod` | Array |
| `GET /hazard/profiling/httr/signature/search/by-cichem-id/{cichemId}` | Retrieve transcriptomic signatures | `detail`, `cipher-httr-signature` | Array |
| `GET /hazard/skin-sensitization/search/by-cichem-id/{cichemId}` | Retrieve skin sensitization records | `summary`, `detail` | Object with `data[]` |

### Targeted assays

| Method and path | Purpose | Projection or option | Response |
|---|---|---|---|
| `GET /hazard/targeted-assays/bioactivity/assay-list/search/by-cichem-id/{cichemId}` | Retrieve bioactivity by assay list or tissue | `cipher-potency-assay-list`, `cipher-potency-tissue` | Object with `data[]` |
| `GET /hazard/targeted-assays/bioactivity/mc/representative/search/by-cichem-id/{cichemId}` | Retrieve representative multi-concentration sample data | `cipher-mbc-dist-histo` | Object with `data[]` |
| `GET /hazard/targeted-assays/bioactivity/mc/summary` | Retrieve the multi-concentration median AC50 summary | `cipher-mc-sum-med-ac50` | Object with `data[]` |
| `GET /hazard/targeted-assays/bioactivity/minimum/search/by-cichem-id/{cichemId}` | Retrieve minimum bioactivity | omitted | Object with `data[]` |
| `GET /hazard/targeted-assays/bioactivity/search/by-cichem-id/{cichemId}` | Retrieve bioactivity and potency details | `cipher-potency-details`, `detail` | Object with `data[]` (sample) |
| `GET /hazard/targeted-assays/bioactivity/summary/assay-list/search/by-cichem-id/{cichemId}` | Retrieve assay list activity and coverage summaries | `cipher-lst-cov-histo`, `cipher-lst-active-histo` | Object with `data[]` |
| `GET /hazard/targeted-assays/bioactivity/summary/search/by-cichem-id/{cichemId}` | Retrieve targeted assay bioactivity summaries | `cipher-ta-exec-sum`, `cipher-assay-summary` | Object with `data[]` |

## Projection errors on otherwise working routes

The service returned HTTP 400 for these client options. The OpenAPI enums omit
them. Two additional views named by the validation responses were verified
successfully and included, `detail` for assessments and `cipher-pod` for HTPP POD.

| Route before `/search/by-cichem-id/{cichemId}` | Rejected projections | Working example |
|---|---|---|
| `/chemical/properties` | `summary` | `cipher-chem-props` |
| `/hazard/assessments` | `standard`, `full` | `detail` |
| `/hazard/in-vivo/summaries` | `summary` | `detail` |
| `/hazard/profiling/htpp/feature` | `summary` | `cipher-htpp-feature` |
| `/hazard/profiling/htpp/pod` | `summary` | `cipher-pod` |
| `/hazard/profiling/httr/pod` | `summary` | `cipher-httr-pod` |
| `/hazard/profiling/httr/signature` | `summary` | `cipher-httr-signature` |

On the HTTR signature route, `detail` returned HTTP 500 for bisphenol A and
HTTP 200 with an empty array for formaldehyde. Only `cipher-httr-signature`
returned a nonempty sample.

## Routes outside the contract

The following 17 operations returned HTTP 404 for every listed request.
The client also defines a histogram lookup by metric, but no metric value
was available to test it. These results apply to the inputs and date above.
For targeted assays, the successful routes use `/hazard/targeted-assays/`.

The client accepts optional `pageSize` and `afterId` for the full use collection
list and both MBC summary list projections. These list tests used `pageSize=2`
where supported by the client. The assay endpoint ID (`aeid`) was 2.

| Method and path | Client projections or JSON request body | Result |
|---|---|---|
| `GET /exposure/use/collections` | `collection`, `full` | 404 |
| `GET /exposure/use/collections/search/by-cichem-id/{cichemId}` | `collections`, `full` | 404 |
| `GET /exposure/use/collections/search/by-collection-id/{collectionId}` | `collections`, `full`, `cipher-collection_chemicals` | 404 |
| `GET /hazard/genotoxicity/search/by-cichem-id/{cichemId}` | `summary`, `detail` | 404 |
| `GET /hazard/genotoxicity/summaries/search/by-cichem-id/{cichemId}` | `summary`, `detail` | 404 |
| `GET /hazard/ta/assay-list-actives-heatmap/search/by-cichem-id/{cichemId}` | `standard`, `full` | 404 |
| `GET /hazard/ta/assay-list-coverage-heatmap/search/by-cichem-id/{cichemId}` | `standard`, `full` | 404 |
| `GET /hazard/ta/expanded-summary-table/search/by-cichem-id/{cichemId}` | `standard`, `full`, `assay-summary` | 404 |
| `GET /hazard/ta/mbc-distribution-histogram` | `standard`, `full` | 404 |
| `GET /hazard/ta/mbc-distribution-histogram/search/by-metric/{metric}` | `standard`, `full` | Untested |
| `GET /hazard/ta/mbc-summary-table` | `standard`, `full` | 404 |
| `GET /hazard/ta/mbc-summary-table/search/by-cichem-id/{cichemId}` | `standard`, `full` | 404 |
| `GET /hazard/ta/median-ac50-distribution` | `standard`, `full` | 404 |
| `GET /hazard/ta/median-ac50-distribution/search/by-cichem-id/{cichemId}` | `standard`, `full` | 404 |
| `GET /hazard/ta/potency-details-table/search/by-aeid/{aeid}` | `standard`, `full` | 404 |
| `GET /hazard/ta/potency-details-table/search/by-cichem-id/{cichemId}` | `standard`, `full`, `cipher-potency-detail` | 404 |
| `POST /exposure/use/collections/search/by-cichem-id` | `{"cichemIds":["CICHEM000201822"],"projection":"full"}` | 404 |
| `POST /exposure/use/collections/search/by-collection-id` | `{"collectionIds":[856],"projection":"full"}` | 404 |

## Sources and limits

The [About page](https://apps.chemicalinsights.ul.org/cipher/about) provided
the API origin. The [client entry point](https://apps.chemicalinsights.ul.org/cipher/_nuxt/BgvC4SLd.js)
for build `4a237ef8-aea2-4b0e-a067-4f177877ee8f` linked the following modules.
These build-specific links may expire. To refresh, follow the current page's
module imports and compare the methods, URL templates, query choices and bodies.

- [Chemistry and collections](https://apps.chemicalinsights.ul.org/cipher/_nuxt/C5CRHpXs.js) and [collection integration](https://apps.chemicalinsights.ul.org/cipher/_nuxt/CO9kZTho.js)
- [Exposure and toxicokinetics](https://apps.chemicalinsights.ul.org/cipher/_nuxt/m8leZS8l.js)
- [Hazard and targeted assays](https://apps.chemicalinsights.ul.org/cipher/_nuxt/BjfxbaQJ.js) and [structure images](https://apps.chemicalinsights.ul.org/cipher/_nuxt/CJdZt0HW.js)

The checks used bisphenol A (`CICHEM000201822`, `CICOMP000001826`),
formaldehyde (`CICHEM000206375`) for selected hazard requests and collection
856. The contract records request combinations that succeeded. A required
query parameter means the documented examples always supplied it. The server
may also accept other combinations.

Response schemas pool fields across successful projections for each operation.
Properties are optional. Fields observed only as null have an unconstrained
schema. Types reflect the sample and may differ for other chemicals. The
SEEM3 consensus histogram and the `detail` bioactivity response exceeded the
6,000,000-byte sampling limit. Only complete rows from the start of those
responses contributed to the schemas. No sample payloads are needed for
routine offline tests.

The contract passed OpenAPI validation. `specmill::read_operations()` 0.5.17
read 65 operations with no diagnostics. To repeat the parser check from
the repository root, run the following in R.

```r
x <- specmill::read_operations("schema/openapi.json")
stopifnot(
  length(x$operations) == 65L,
  length(x$unsupported_operations) == 0L,
  length(x$diagnostics) == 0L,
  length(x$body_diagnostics) == 0L
)
```
