# Explore CIPHER data in R

<div class="home-logo">
<img class="logo" src="reference/figures/scytale-logo.svg" alt="Scytale hex logo" width="120">
</div>

**scytale** is an unofficial R client for [UL Chemical Insights’ CIPHER platform](https://apps.chemicalinsights.ul.org/cipher/).
Find a chemical, follow its exposure records or query a versioned DuckDB snapshot.

A **scytale** (pronounced **SKIT-uh-lee**, rhyming with *Italy*) was a rod
used in ancient Sparta to send secret messages. The sender wrote across a
strip wound around the rod, and the recipient rewrapped it around a rod of
the same diameter to read it. [Northern Kentucky University’s notes on the scytale](https://websites.nku.edu/~christensen/1402%20other%20transposition%20ciphers.pdf#page=15)

<div class="identity-demo">
<fieldset>
<legend>Look up a chemical</legend>
<input type="radio" id="cas" name="identity" checked>
<label for="cas">CAS RN</label>
<input type="radio" id="synonym" name="identity">
<label for="synonym">Synonym</label>
<input type="radio" id="dtxsid" name="identity">
<label for="dtxsid">DTXSID</label>
<div class="example-record" id="bisphenol">
<div class="lookup-call">
<code><a href="reference/cipher_lookup.html">cipher_lookup</a>(<span>&quot;80-05-7&quot;</span>, path = db)</code>
<dl>
<dt>Preferred name</dt><dd>Bisphenol A</dd>
<dt>CAS RN</dt><dd>80-05-7</dd>
<dt>DTXSID</dt><dd>DTXSID7020182</dd>
<dt>CICHEM ID</dt><dd>CICHEM000201822</dd>
</dl>
</div>
<figure><img src="structures/bisphenol-a.svg" alt="Structural formula of bisphenol A" width="420" height="208"></figure>
</div>
<div class="example-record" id="acetaminophen">
<div class="lookup-call">
<code><a href="reference/cipher_lookup.html">cipher_lookup</a>(<span>&quot;Paracetamol&quot;</span>, path = db)</code>
<dl>
<dt>Preferred name</dt><dd>Acetaminophen</dd>
<dt>CAS RN</dt><dd>103-90-2</dd>
<dt>DTXSID</dt><dd>DTXSID2020006</dd>
<dt>CICHEM ID</dt><dd>CICHEM000200063</dd>
</dl>
</div>
<figure><img src="structures/acetaminophen.svg" alt="Structural formula of acetaminophen" width="420" height="208"></figure>
</div>
<div class="example-record" id="caffeine">
<div class="lookup-call">
<code><a href="reference/cipher_lookup.html">cipher_lookup</a>(<span>&quot;DTXSID0020232&quot;</span>, path = db)</code>
<dl>
<dt>Preferred name</dt><dd>Caffeine</dd>
<dt>CAS RN</dt><dd>58-08-2</dd>
<dt>DTXSID</dt><dd>DTXSID0020232</dd>
<dt>CICHEM ID</dt><dd>CICHEM000202325</dd>
</dl>
</div>
<figure><img src="structures/caffeine.svg" alt="Structural formula of caffeine" width="420" height="208"></figure>
</div>
</fieldset>
<p>Examples from CICHEM 2026 Q4, revision 1. <a href="articles/chemical-identity.html">Set up the local database</a> to use your own identifiers.</p>
</div>

<div class="start-here">
<div>

## Install scytale

Install from GitHub with R 4.1 or later.

```r
install.packages("pak")
pak::pkg_install("seanthimons/scytale")
library(scytale)
```

[Diagnose your setup with scytale_sitrep()](articles/getting-started.html#diagnose-your-setup)

[Check your CIPHER API connection](reference/cipher_check_connection.html)

[Make your first API request →](articles/getting-started.html)

</div>
<div>

## Guides

- [Look up chemical identities](articles/chemical-identity.html)<br>
  Match names, synonyms and identifiers offline.
- [Query DuckDB databases](articles/duckdb.html)<br>
  Use dplyr to query remote tables and local snapshots.
- [Choose a dataset and track updates](articles/snapshots.html)<br>
  Compare file sizes, pin versions and check for revisions.

</div>
</div>

Browse the [function reference](reference/index.html) for all 65 observed API
operations and the database helpers. See [authors and citation](authors.html)
and the [MIT license](LICENSE-text.html).

## Cite CIPHER

Credit UL Research Institutes’ Chemical Insights when using CIPHER. Include
both citations when your work uses the website and its data. [CIPHER citation guidance and data sources](https://apps.chemicalinsights.ul.org/cipher/about)

- Website — Gong, H., et al. (2026). [UL Research Institutes’ Chemical Insights’ Platform for Hazard, Exposure, and Risk (CIPHER)](https://doi.org/10.60752/102376.31400190).
- Data — Rashid, A., et al. (2026). [UL Research Institutes’ Chemical Insights' Data Platform](https://doi.org/10.60752/102376.35297437).
