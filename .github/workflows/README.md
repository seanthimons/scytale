# Scytale automation

The workflows pin [baseline](https://github.com/seanthimons/baseline) by
commit. Dependabot checks action pins weekly. The routine checks and site
preview need only the built-in GitHub token. Coverage stays in Actions.

## Documentation

Pushes to main, pull requests and manual **pkgdown** runs build the
`scytale-pkgdown` artifact. Unzip it and open `index.html` to preview the site.
To recreate it locally, install the checkout and pkgdown, then run
`Rscript dev/build-site.R` from the package root. The preview includes an
offline search index. The guides use recorded metadata and a dry run, so
building the examples requires no CIPHER or Figshare access.

Both the preview and Pages jobs use the same site build. It installs pkgdown,
scytale and their required dependencies. DuckDB stays optional. If a guide
needs another package at build time, list it in `Config/Needs/website`.

The homepage examples come from CICHEM 2026 Q4 revision 1. The three SVGs
in `pkgdown/assets/structures/` were drawn with RDKit from the matching
`smiles` values in `cichem_views.mv_chemical_compounds`. When updating them,
match the structures and example output by CICHEM ID.

To publish, enable GitHub Actions as the Pages source when the repository
plan supports it. Review site visibility before running **pkgdown** from
main with **deploy** checked.

## Optional workflows

Store tokens as repository Actions secrets. Each workflow receives only its
named secret.

| Workflow | Secret | Use |
| --- | --- | --- |
| Release | `RELEASE_PAT` | Contents and pull requests read/write on scytale. Run `prepare-pr`, merge the resulting PR, then run `publish` on main. Both modes default to dry runs. |
| Update baseline pins | `BUMP_PAT` | Contents, pull requests and workflows read/write on scytale. Run manually to update all baseline pins together. |
| Add to project | `ADD_TO_PROJECT_PAT` | Classic token with `project` and private-repo access. Set the Actions variable `ADD_TO_TOOLING_PROJECT=true` to add newly opened issues to the Tooling project. |

The release check refreshes the specmill manifest for the version bump in
the release PR. Publishing checks the merged files without rewriting them.
