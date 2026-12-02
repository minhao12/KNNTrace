#!/usr/bin/env Rscript

suppressPackageStartupMessages(library(data.table))

args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 3L) {
  stop("Usage: Rscript rank_3586_missing_rate.R ORIGINAL_RANKING_SCRIPT INPUT_MATRIX OUTPUT_PREFIX")
}

scoring_functions <- c("entropy_fun", "minmax", "calc_one_locus")
for (expr in parse(file = args[1])) {
  if (is.call(expr) && identical(expr[[1]], as.name("<-")) &&
      is.symbol(expr[[2]]) && as.character(expr[[2]]) %in% scoring_functions) {
    eval(expr)
  }
}
stopifnot(all(vapply(scoring_functions, exists, logical(1), mode = "function")))

dt <- fread(args[2], sep = "\t")
stopifnot(identical(names(dt)[1:2], c("accession", "label")))

loci <- names(dt)[-(1:2)]
stopifnot(length(loci) == 3586L, !anyDuplicated(loci))

labels <- as.character(dt$label)
label_levels <- sort(unique(labels))
ranking <- rbindlist(lapply(loci, function(locus) {
  calc_one_locus(dt[[locus]], labels, label_levels, locus)
}))

ranking[, nmi_component := minmax(nmi)]
ranking[, hamming_separation_component := minmax(pmax(hamming_separation, 0))]
ranking[, core_score := 0.45 * nmi_component +
                         0.45 * hamming_separation_component +
                         0.10 * call_rate]
ranking[, final_score := core_score * missing_rate]

setorder(
  ranking,
  -final_score,
  -core_score,
  -hamming_separation_component,
  -nmi_component,
  -call_rate,
  locus
)

ranking[, rank := .I]
setcolorder(ranking, c("rank", "locus", "final_score", "core_score"))

ranked_columns <- c("accession", "label", ranking$locus)
fwrite(ranking, paste0(args[3], "_ranking.tsv"), sep = "\t")
fwrite(dt[, ..ranked_columns], paste0(args[3], "_matrix.tsv"), sep = "\t")
