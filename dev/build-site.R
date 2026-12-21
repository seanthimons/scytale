# Build the downloadable site from the project root with scytale installed.
pkgdown::build_site_github_pages(new_process = FALSE, install = FALSE)

# Browsers block fetch("file:///.../search.json"). Bundle the same records
# beside pkgdown's scripts and point search results into the unpacked site.
index <- jsonlite::read_json("docs/search.json")
# Some reference sections yield empty entries with no target.
index <- Filter(function(entry) length(entry$path) > 0L, index)
base <- paste0(sub("/+$", "", pkgdown::as_pkgdown(".")$meta$url), "/")
for (i in seq_along(index)) {
  stopifnot(startsWith(index[[i]]$path, base))
  index[[i]]$path <- substring(index[[i]]$path, nchar(base) + 1L)
}
cat(
  "\nif (location.protocol === 'file:') scytaleLocalSearch(",
  jsonlite::toJSON(index, auto_unbox = TRUE), ");\n",
  file = "docs/extra.js", append = TRUE, sep = ""
)
