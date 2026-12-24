# scytale <img src="man/figures/scytale-logo.svg" align="right" width="120" alt="Scytale hex logo" />

Use the unofficial UL Chemical Insights CIPHER client to look up chemicals,
query a remote DuckDB database or download a versioned release for offline
analysis. The public requests observed in December 2026 required no key.

A **scytale** (pronounced **SKIT-uh-lee**, rhyming with *Italy*) was a rod
used in ancient Sparta to send secret messages. The sender wrote across a
strip wound around the rod, and the recipient rewrapped it around a rod of
the same diameter to read it. [Northern Kentucky University’s notes on the scytale](https://websites.nku.edu/~christensen/1402%20other%20transposition%20ciphers.pdf#page=15)

From the project root, install the package and its dependencies with
`pak::local_install(".")`. The generated client runs without specmill.
API calls and file downloads need no database packages. For the database
examples, install the optional packages once.

```r
install.packages(c("DBI", "duckdb", "dplyr", "dbplyr"))
```

Only `cipher_tbl()` needs dplyr and dbplyr. For `cipher_connect()` and
`cipher_lookup()` alone, DBI and duckdb are enough.

## Check your setup

Run `scytale_sitrep()` to see the installed versions, dry-run and verbose
settings, and optional database dependencies. The default report stays
offline and writes no file.

```r
report <- scytale::scytale_sitrep()
report$local_checks

# Opt in to two small requests, with no database download
online <- scytale::scytale_sitrep(online = TRUE)
subset(online$checks, !is.na(component))
```

The online report checks CIPHER health by HTTP status and whether Figshare
can return the quarterly article's version list. A skipped service has no
individual check. Dry-run mode skips both requests. See the
[diagnostics guide](https://seanthimons.github.io/scytale/articles/getting-started.html#diagnose-your-setup)
to check local files or save a log.

Run `scytale::cipher_check_connection()` to check whether the CIPHER API’s
health endpoint responds and reports `UP`. The result includes the HTTP
status and CIPHER’s reported health status.

## Cite CIPHER

Scytale accesses data from UL Research Institutes’ Chemical Insights.
Use the citation for the resource you used and include both when your work
uses the website and its data. For a pinned snapshot, record the versioned
DOI from its Figshare record. [CIPHER citation guidance and data sources](https://apps.chemicalinsights.ul.org/cipher/about)

- Website — Gong, H., et al. (2026). *UL Research Institutes’ Chemical Insights’ Platform for Hazard, Exposure, and Risk (CIPHER).* UL Research Institutes. [DOI 10.60752/102376.31400190](https://doi.org/10.60752/102376.31400190)
- Data — Rashid, A., et al. (2026). *UL Research Institutes’ Chemical Insights' Data Platform.* UL Research Institutes. [DOI 10.60752/102376.35297437](https://doi.org/10.60752/102376.35297437)

## Look up a chemical

Search by CAS RN. Review the matches before choosing an identifier, since
even an exact query can return multiple records.

```r
library(scytale)

hits <- get_chemical_search_equal(query = "80-05-7", projection = "standard")
vapply(hits$data, function(x) x$preferredName, character(1))

# Select the bisphenol A record by its full CIPHER identifier.
ids <- vapply(hits$data, function(x) x$cichemId, character(1))
id <- "CICHEM000201822"
stopifnot(id %in% ids)
details <- get_chemical_details_by_cichem_id(cichem_id = id, projection = "full")
samples <- get_exposure_media_sample_summary_by_cichem_id(id, projection = "detail")
length(samples)
```

### Preferred names and synonyms

Search results include `preferredName`. The identifiers endpoint's
`synonyms` projection also returns alternate CAS numbers. Select the
`synonym` records to keep just the names.

```r
library(scytale)

hits <- get_chemical_search_equal("80-05-7", "standard")$data
match_bpa <- Filter(function(x) x$cichemId == "CICHEM000201822", hits)
stopifnot(length(match_bpa) == 1L)
bpa <- match_bpa[[1]]
identifiers <- get_chemical_identifiers_by_cichem_id(bpa$cichemId, "synonyms")
names_only <- Filter(function(x) x$typeName == "synonym", identifiers)
synonyms <- unique(vapply(names_only, function(x) x$value, character(1)))
list(preferred_name = bpa$preferredName, synonyms = head(synonyms))
```

For bulk chemistry work, the [platform release notes](https://ndownloader.figshare.com/files/72704566)
describe CICHEM as UL's chemical identity and structure database. Its
`platform/cichem_views` snapshot ships as a ZIP. The 2026 Q4 revision 1
download is 1.23 GB and extracts to 4.44 GB. The API example above needs
no database download.

JSON results are nested lists. The structure image endpoint returns raw PNG
bytes. Pass plain text for path arguments. Use the function's help page to
see the observed projections. For example, `?get_chemical_search_equal`
lists `standard` and `full`. To inspect a request offline, turn on
`scytale_dry_run(TRUE)` and call the wrapper. Restore normal API calls
with `scytale_dry_run(FALSE)`. Dry-run mode also suppresses online sitrep checks.
Use `scytale_run_verbose(TRUE)` to see request methods and response status
codes. [Request diagnostics and controls](https://seanthimons.github.io/scytale/articles/getting-started.html#check-a-request-offline)

The [endpoint reference](https://github.com/seanthimons/scytale/blob/main/schema/NOTES.md) covers the six endpoint families,
sample requests, known projection errors and the routes excluded from the
contract. Responses, access requirements and rate limits may change.

## Resolve names and identifiers offline

Use `cipher_lookup()` with a local CICHEM database to search preferred names,
systematic names, synonyms, CAS RNs, DTXSIDs, InChIKeys and CICHEM IDs.
If you already have the extracted file, set `path` to it and skip the
download. Otherwise, allow about 5.7 GB for the archive and extraction.

```r
library(scytale)

# One-time download
path <- cipher_download("platform/cichem_views", "~/cipher-data", version = 1)

# No network access needed from here
hits <- cipher_lookup(
  c("Bisphenol A", "BPA", "80-05-7", "DTXSID7020182", "IISBACLAFKSPIT-UHFFFAOYSA-N"),
  path = path
)
hits[c("query", "matched_by", "cichem_id", "preferred_name")]
head(hits$synonyms[[1]])
```

Matching is exact and ignores case and surrounding whitespace. Each matching
chemical gets one row per input position. Check `query_index` for repeated
inputs and gaps from unmatched terms. The `cas_rns`, `dtxsids` and `synonyms`
list columns keep multiple active values together. The lookup joins the
compounds and identifiers tables on `chemical_id` in both tables.

For repeated queries, reuse a connection. Set `type` to restrict the search.
Inactive CAS RNs and DTXSIDs are excluded by default. Including them can turn
a single match into several, so inspect `matched_by` before selecting one.

```r
con <- cipher_connect(path = path)
tryCatch(
  cipher_lookup("50-00-0", con = con, type = "casrn", include_inactive = TRUE)[
    c("matched_by", "cichem_id", "preferred_name")
  ],
  finally = DBI::dbDisconnect(con)
)
```

## Find a database and check its size

`cipher_databases()` fetches only public Figshare metadata. It covers the
[quarterly platform article](https://api.figshare.com/v2/articles/35297437)
and [six standalone source articles](https://github.com/seanthimons/scytale/blob/main/schema/DATA-ACCESS.md). For example,
`platform/ciexpo_media` contains summaries, while `source/ciexpo_media`
includes individual measurements. A source file can be several gigabytes.

```r
library(scytale)

catalog <- cipher_databases()
catalog$MiB <- round(catalog$bytes / 1024^2, 1)
catalog[c("dataset", "MiB", "version", "article_id", "file_id")]

# All ten ZIPs in one specific quarterly release
platform <- cipher_databases("platform", version = 1)
platform[c("dataset", "filename", "bytes")]

# Inspect the 5.36 GB source article without transferring the database
cipher_databases("source/ciexpo_media", version = 2)
```

## Find available versions

Use `cipher_versions()` with one dataset key to see its history, newest first.
This reads Figshare metadata only.

```r
library(scytale)

versions <- cipher_versions("source/ciexpo_media")
versions[c("version", "published_date", "filename", "bytes", "doi", "latest")]
```

| Article version | Filename |
|---|---|
| 2 | `ciexpo_media_V1.duckdb` |
| 1 | `ciexpo_media_v0.duckdb` |

Pass the **article version** from the `version` column to `cipher_connect()`
or `cipher_download()`. For example, to query `ciexpo_media_V1.duckdb`, use
`cipher_connect("source/ciexpo_media", version = 2)`. Omitting `version`
selects the latest article version.

For quarterly snapshots, try `cipher_versions("platform/cichem_views")`.
Only versions containing that dataset appear. Save the selected row with
your analysis for its versioned DOI, file ID and checksum. Check the
license and citation for each publication.

## Check for quarterly updates

`cipher_check_updates()` compares the newest local copy of each platform
dataset with the [Figshare article](https://api.figshare.com/v2/articles/35297437).
It reads filenames and public metadata without opening or downloading databases.
Use the folder you passed to `cipher_download()`, or compare with a pinned
article version without keeping any local files.

```r
library(scytale)

# Check all datasets against the original release
updates <- cipher_check_updates(version = 1)
updates[updates$update_available, ]

# Check just the CICHEM snapshot saved earlier
cichem <- cipher_check_updates("platform/cichem_views", dest_dir = "~/cipher-data")
cichem[c("baseline", "latest", "status", "version")]
```

`new_quarter` and `new_revision` distinguish a quarterly release from a
correction within a quarter. An article edit with unchanged release labels
doesn't trigger an update. Missing local datasets appear as `not_downloaded`.
To fetch a specific update, pass that row's `dataset` and `version` to
`cipher_download()`. Earlier snapshots stay in place.

The [snapshot workflow](https://github.com/seanthimons/scytale/actions/workflows/check-snapshots.yaml)
checks the platform article on the first of each month at 07:23 UTC. You can
also run it manually from GitHub Actions on `main`. It compares against version 1 and
opens one issue listing previously unreported snapshots, including revisions
and new datasets. It checks both open and closed reports, so closing an issue
acknowledges those snapshots. The workflow downloads no databases.

## Query a remote source

Pass a `source/` key to `cipher_connect()`. DuckDB uses its
[httpfs extension](https://duckdb.org/docs/lts/core_extensions/httpfs/https)
to read the required blocks over HTTPS. The first query may install the
extension. A wide scan can still transfer much of the file. For whole-file
checksum verification or repeated scans, use `cipher_download()`.

`cipher_tbl()` takes a connection, a schema name and a table name.
Use dplyr to narrow the query to bisphenol A. dbplyr translates the
pipeline into SQL, and `collect()` brings the result into R.

```r
library(scytale)
library(dplyr)

con <- cipher_connect("source/ciexpo_media", version = 2)
bpa <- tryCatch(
  cipher_tbl(con, "ciexpo_media", "chemicals") %>%
    filter(cichem_id == "CICHEM000201822") %>%
    distinct(cichem_id, preferred_name, dtxsid) %>%
    collect(),
  finally = DBI::dbDisconnect(con)
)
bpa
```

Keep the connection open until you collect the result. The
[DuckDB guide](https://seanthimons.github.io/scytale/articles/duckdb.html)
shows how to join tables, count measurements by medium and use SQL directly.
CIEXPO-Media's `reported_chemical_name` is the name a source reported for a
record. Use the identifiers API for curated synonyms.

## Download and open one file

This example transfers about 10 MB and extracts a 28 MB database. Choose a
directory with space for both. Replace `tempdir()` with a persistent folder
such as `"~/cipher-data"` to keep the file across R sessions.

```r
library(scytale)
library(dplyr)

dest <- file.path(tempdir(), "cipher-data")
path <- cipher_download("platform/ciexpo_emission", dest, version = 1)
path

con <- cipher_connect(path = path)
tryCatch(
  cipher_tbl(con, "main", "_release") %>%
    select(release_version, revision) %>%
    collect(),
  finally = DBI::dbDisconnect(con)
)
```

Standalone databases use the same function. This separate example downloads
the 31 MB CITK file without a ZIP step.

```r
citk <- scytale::cipher_download("source/citk", tempdir(), version = 1)
file.info(citk)$size
```

Each call resolves just the selected article. Transfers stream to disk.
The downloader checks the size, available Figshare MD5, DuckDB signature
and any enclosed SHA-256. It accepts a flat ZIP containing the expected
database and an optional matching checksum file. After verification it
discards the ZIP and publishes the directory under the destination.

Repeat calls refresh metadata and verify the local checksum before reusing
the file. Keep the checksum files alongside the database. If the local copy
changes, the downloader stops and preserves it. Move the directory aside
or use another destination to get a fresh copy. For offline work, pass the
saved path directly to `cipher_connect(path = path)`. This skips Figshare
metadata requests.

## Maintain the client

The [schema provenance](https://github.com/seanthimons/scytale/blob/main/schema/README.md) records the unofficial OpenAPI
3.1 input for 65 successful operations among 83 observed routes. Generation
uses the pinned local copy. The other 18 routes have no wrappers.

Install the reviewed generator for development. This checkout was verified
with specmill 0.5.17 and roxygen2 8.1.1.

```r
remotes::install_github("seanthimons/specmill@0a0b01025a826f6f68199e9c9fdc92880ac22abd")
```

Run the following from the project root. Review the plan before applying.

```sh
Rscript dev/generate.R --plan
Rscript dev/generate.R
Rscript dev/generate.R --check
Rscript -e 'testthat::test_local(stop_on_failure = TRUE)'
R CMD build .
R CMD check --no-manual scytale_*.tar.gz
```

Edit service selection, names, parameter help and fixed request examples in
`apis/`. The maintenance command checks the schema hash and calls
`specmill::generate_client()` for wrappers, documentation and request tests.
Check mode also verifies implementation and contract coverage. Keep
`.specmill/` under version control. Use `dev/init.R` only to replay the initial
scaffold in a fresh directory.

The two private diagnostic routes are defined separately in
`schema/diagnostics.yml`. Review the proposed targets in the plan before
changing `sitrep.probes` in `specmill.yml`. Keep offline checks in
`R/sitrep_checks.R`. The generator owns `R/api_sitrep.R` and its help page.
See [specmill client diagnostics](https://seanthimons.github.io/specmill/articles/troubleshooting.html#client-diagnostics).

The package owns the HTTP helper and session controls. Figshare and DuckDB
code lives in `R/figshare.R`, `R/updates.R`, `R/download.R`, `R/connect.R` and
`R/lookup.R`. Tests use
reduced public metadata and small local fixtures. Routine tests make no
live requests.
