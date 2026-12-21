# Scytale automation

The workflows pin [baseline](https://github.com/seanthimons/baseline) by
commit. Dependabot checks action pins weekly. The routine checks and site
preview need only the built-in GitHub token. Coverage stays in Actions.

## Documentation

Pushes to main, pull requests and manual **pkgdown** runs build the
`scytale-pkgdown` artifact. Unzip it and open `index.html` to preview the site.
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
