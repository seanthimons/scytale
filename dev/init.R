# Recreate the initial scaffold in a new directory. Review settings before use.
# Later YAML and helper edits are maintained with dev/generate.R.
.client_root <- specmill::script_root('init.R')
init_main <- function(root) {
  if (file.exists(root)) stop('Choose a new destination directory')
  schema <- "schema/openapi.json"
  schema <- file.path(.client_root, schema)
  specmill::initialize_client(root, schema,
    package = "scytale",
    title = "Access UL Chemical Insights CIPHER Data",
    author = base::evalq(list(given = "Sean", family = "Thimons", email = "thimons.sean@gmail.com"), envir = base::baseenv()),
    license = "MIT + file LICENSE",
    base_url = NULL,
    naming = "operation_id",
    group_by = "tag",
    name_case = "snake_case",
    companions = base::evalq(character(0), envir = base::baseenv()),
    naming_options = NULL)
}
if (sys.nframe() == 0L) {
  args <- commandArgs(trailingOnly = TRUE)
  if (length(args) != 1L) stop("Usage: Rscript dev/init.R NEW_DIRECTORY")
  init_main(args[[1L]])
}
