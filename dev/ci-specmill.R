# Use the same generator in pull requests and baseline's release job.
if (identical(Sys.getenv("GITHUB_ACTIONS"), "true")) {
  if (!requireNamespace("pak", quietly = TRUE)) {
    install.packages("pak", repos = "https://cloud.r-project.org")
  }
  pak::pkg_install(c(
    "seanthimons/specmill@0a0b01025a826f6f68199e9c9fdc92880ac22abd",
    "roxygen2@8.1.1"
  ), ask = FALSE)
}

source("dev/generate.R")

# The release version bump changes the DESCRIPTION fingerprint. Permit only
# the manifest refresh in the release PR. Publishing must be read-only.
if (identical(Sys.getenv("RELEASE_MODE"), "prepare-pr")) {
  plan <- specmill::generate_client(".", config = "specmill.yml", mode = "plan")
  changes <- Filter(function(x) x$action != "unchanged", plan$files)
  for (change in changes) {
    if (change$file != ".specmill/manifest.json" || change$action != "write") {
      stop("Resolve generation drift before release in ", change$file)
    }
  }
  generate_main(".", character())
}
generate_main(".", "--check")
