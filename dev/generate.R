# Run from any working directory with Rscript dev/generate.R [--plan|--check].
.client_root <- specmill::script_root('generate.R')

generate_main <- function(
  root = .client_root,
  args = commandArgs(trailingOnly = TRUE)
) {
  mode <- if (!length(args)) {
    'apply'
  } else if (identical(args, '--plan')) {
    'plan'
  } else if (identical(args, '--check')) {
    'check'
  } else {
    stop('Usage: Rscript dev/generate.R [--plan|--check]')
  }
  manifest <- read.csv(file.path(root, 'schema', 'manifest.csv'))
  hash <- digest::digest(
    file = file.path(root, 'schema', 'openapi.json'),
    algo = 'sha256'
  )
  stopifnot(identical(hash, manifest$sha256))
  result <- specmill::generate_client(
    root,
    config = 'specmill.yml',
    mode = mode
  )
  if (mode == 'plan') {
    print(result)
  }
  print(table(vapply(result$files, `[[`, '', 'action')))
  if (mode == 'check') {
    coverage <- specmill::inspect_client(root)$coverage
    # The two private probe routes are outside the pinned public CIPHER schema.
    probes <- c('cipher_health', 'figshare')
    stopifnot(all(vapply(coverage[probes], function(x) x$total == 1L, logical(1))))
    coverage[probes] <- NULL
    for (field in c('total', 'implemented', 'contracts')) {
      stopifnot(
        sum(vapply(coverage, `[[`, integer(1), field)) == manifest$operations
      )
    }
  }
  invisible(result)
}

if (sys.nframe() == 0L) {
  generate_main()
}
