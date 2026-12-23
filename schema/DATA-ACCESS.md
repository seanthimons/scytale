# CIPHER data access beyond the web client

Verified 2026-12-21. The CIPHER web client still served the build recorded in
[the endpoint reference](NOTES.md). Its table component [exports CSV and Excel in
the browser](https://apps.chemicalinsights.ul.org/cipher/_nuxt/BBttASJy.js).
No additional CIPHER data route was identified. UL also publishes data through
Figshare, where six uncompressed DuckDB files support read-only remote queries.

| Goal | Starting point |
|---|---|
| Look up a few chemicals or view the current dashboard data | [CIPHER requests](NOTES.md#try-a-lookup) |
| Retrieve individual measurements, limits and nondetect flags | [CIEXPO-Media source tables](#query-individual-measurements-from-r) |
| Reproduce dashboard summaries across chemicals | [Quarterly platform snapshots](#quarterly-platform-snapshots) |
| Map CAS RNs, CICHEM IDs, DTXSIDs and InChIKeys for the ROCKS collection | [ROCKS annotations workbook and dictionary](https://doi.org/10.60752/102376.34027221.v2) |
| Discover releases and pin input versions | [Figshare JSON endpoints](#figshare-json-endpoints) |

## Query individual measurements from R

The [CIEXPO-Media source](https://doi.org/10.60752/102376.34439610.v2)
contains 43,273,761 rows in `harmonized_sample_data`. The quarterly media file
has sample summaries and study detections. Use the source file when you need
individual results. The [CSV dictionary](https://ndownloader.figshare.com/files/72794929)
describes the measurement, location, quality and detection fields.

For a dplyr workflow, see [how to join measurements with `cipher_tbl()`](https://seanthimons.github.io/scytale/articles/duckdb.html).
The SQL example below shows how to query the file directly without scytale.
It uses DBI and DuckDB for R with the [httpfs extension](https://duckdb.org/docs/stable/core_extensions/httpfs/overview).
The first installation requires network access. The file server returned
HTTP 206 for a byte-range request. DuckDB can read selected blocks from the
5.36 GB file without first saving a local copy. Large scans can still transfer
substantial data. Use a local copy for repeated analysis.

```r
library(DBI)

cipher_samples <- function(cichem_id) {
  con <- dbConnect(duckdb::duckdb(), config = list(threads = 2))
  on.exit(dbDisconnect(con, shutdown = TRUE), add = TRUE)
  dbExecute(con, "INSTALL httpfs")
  dbExecute(con, "LOAD httpfs")
  dbExecute(con, "
    ATTACH 'https://ndownloader.figshare.com/files/72794935' AS src (READ_ONLY)
  ")
  dbGetQuery(con, "
    SELECT c.cichem_id, c.casrn, s.source_name_abbr, m.harmonized_medium,
           x.reported_result, x.reported_units, x.cleaned_units, x.detected,
           x.nd_flag, x.lod, x.loq, x.qc_flag, x.sample_year
    FROM src.ciexpo_media.harmonized_sample_data AS x
    JOIN src.ciexpo_media.chemicals AS c ON x.chemical_id = c.id
    JOIN src.ciexpo_media.media AS m ON x.media_id = m.id
    JOIN src.ciexpo_media.source AS s ON x.source_id = s.id
    WHERE c.cichem_id = ?
    LIMIT 5
  ", params = list(cichem_id))
}

cipher_samples("CICHEM000201822")
```

The example returns up to five unordered rows for bisphenol A with matching
chemical, medium and source records. To retain rows missing medium or source
metadata, use left joins for those tables. A CICHEM ID
can map to multiple source chemical records. Join on the local chemical key
before filtering, and retain the result flags alongside the measurement.
A blank result with a nondetect flag should stay distinguishable from zero.
The source also has `harmonized_study_data` and separate tables ending in
`_nta` for non-targeted analyses.

## Other remote databases

The file links below point directly to DuckDB databases. Each opened remotely
in read-only mode and the listed tables appeared in its catalog. Substitute the
file URL in the `ATTACH` statement above and use the appropriate schema.
The dictionaries apply to the source releases. Table names and fields can
differ in the quarterly snapshots.

| Versioned publication | DuckDB file | Example tables under `src` | CSV dictionary |
|---|---|---|---|
| [CIEXPO-Media](https://doi.org/10.60752/102376.34439610.v2) | [72794935](https://ndownloader.figshare.com/files/72794935) | `ciexpo_media.harmonized_sample_data`, `ciexpo_media.harmonized_study_data` | [Media](https://ndownloader.figshare.com/files/72794929) |
| [CIEXPO-Use](https://doi.org/10.60752/102376.34436973.v2) | [72794755](https://ndownloader.figshare.com/files/72794755) | `ciexpo_use.product_composition_data`, `cdr.consumer_data`, `qsur.qsur_data` | [Use](https://ndownloader.figshare.com/files/72794752) |
| [CIEXPO-Emission](https://doi.org/10.60752/102376.34448379.v2) | [72794872](https://ndownloader.figshare.com/files/72794872) | `ciexpo_emission.emission`, `ciexpo_emission.production_use` | [Emission](https://ndownloader.figshare.com/files/72794869) |
| [CIEXPO-Intake](https://doi.org/10.60752/102376.34449465.v2) | [72794719](https://ndownloader.figshare.com/files/72794719) | `ciexpo_intake.intake`, `ciexpo_intake.pathways` | [Intake](https://ndownloader.figshare.com/files/72794716) |
| [CITox-Profiling](https://doi.org/10.60752/102376.34500729.v1) | [70144602](https://ndownloader.figshare.com/files/70144602) | `main.mv_httr_signature_summary`, `main.mv_htpp_feature_summary` | — |
| [CITK](https://doi.org/10.60752/102376.35054437.v1) | [71793751](https://ndownloader.figshare.com/files/71793751) | `ivive_citk.chemicals`, `ivive_citk.httk`, `ivive_citk.invivo` | — |

For transcriptomic signatures, the profiling summary table is another source
to inspect when the [HTTR detail request fails](NOTES.md#projection-errors-on-otherwise-working-routes).
Its equivalence to the detail response has not been established.

## Quarterly platform snapshots

UL's [2026 Q4 release, revision 1](https://doi.org/10.60752/102376.35297437.v1)
has [ten DuckDB ZIP archives and release notes](https://api.figshare.com/v2/articles/35297437/versions/1).
Choose a domain by filename. The archives cover chemistry, platform
data, exposure, toxicokinetics, profiling, traditional toxicology and targeted assays.
For example, [media](https://ndownloader.figshare.com/files/72658984) is about
126 MB compressed and [emissions](https://ndownloader.figshare.com/files/72658963)
is about 10 MB. Download and extract the ZIP before opening the database.

Both archives passed the Figshare checksum check and the extracted databases
matched their enclosed SHA-256 checksums. In both databases `main._release` records the release,
revision and table counts. The domain's `data_contract_info.columns_data` holds
JSON with column names, types and comments. These describe database tables,
whereas the [OpenAPI file](openapi.json) describes HTTP responses.

Run this SQL in the extracted media database.

```sql
SELECT release_version, revision, table_row_counts FROM main._release;

SELECT table_name, data_version, columns_data
FROM ciexpo_media.data_contract_info;

SELECT id, cichem_id, harmonized_medium, short_source_name,
       detection_count, measurement_count
FROM ciexpo_media.mv_sample_summary
WHERE cichem_id = 'CICHEM000201822'
ORDER BY id;
```

The six selected fields matched all 17 rows in the
[live CIPHER sample summary](https://api.chemicalinsights.ul.org/exposure/media/sample-summary/search/by-cichem-id/CICHEM000201822?projection=detail)
on the verification date. The rows sum to 1,504 detections across 7,255
measurements. This check covered one chemical. A live response may change
independently of the archived version.

## Figshare JSON endpoints

In R, `scytale::cipher_versions("source/ciexpo_media")` combines the version
history and file metadata below. Pass the chosen `version` to
`cipher_connect()` or `cipher_download()`.

These public GET requests use the [Figshare v2 API](https://docs.figshare.com/v2/).
They belong to a separate service and are excluded from the CIPHER contract.

| Verified request | Use |
|---|---|
| [UL Chemical Insights group](https://api.figshare.com/v2/articles?group=56252&page_size=100&order=published_date&order_direction=desc) | Discover publications including new releases. Increment `page` for more results. |
| [Exposure portfolio](https://api.figshare.com/v2/collections/8751453/articles) | Find the four CIEXPO articles. |
| [Latest platform article](https://api.figshare.com/v2/articles/35297437) | Read the current version, citation, license and source links. |
| [Platform files](https://api.figshare.com/v2/articles/35297437/files) | List file IDs, filenames, byte sizes, checksums and download URLs. |
| [Media version history](https://api.figshare.com/v2/articles/34439610/versions) | Find the URL for each published version. |
| [Pinned media release](https://api.figshare.com/v2/articles/34439610/versions/2) | Resolve files for one version. Figshare article version 2 contains the V1 database. |
| [Single media file](https://api.figshare.com/v2/articles/34439610/files/72794935) | Get a stable `download_url` and `computed_md5` without fetching the database. |

Record the article version, file ID and checksum for reproducibility. Use
the returned `download_url` and follow redirects. Avoid saving the temporary
redirect destination. Check the license and citation on each source article.
