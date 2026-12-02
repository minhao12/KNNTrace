# KNNTrace

R scripts and allele-profile matrices for the k-nearest neighbors (KNN) models used in the *Listeria monocytogenes* source-attribution study.

## Scripts

| Script | Purpose |
| --- | --- |
| [knn_cg.R](knn_cg.R) | KNN model using the 1,748-locus cgMLST profiles |
| [knn_wg800.R](knn_wg800.R) | KNN models across wgMLST feature counts, including the final 800-locus model |
| [rank_3586_missing_rate.R](rank_3586_missing_rate.R) | Rank the 3,586 wgMLST loci in the labeled training matrix using a missing-rate-weighted score |

The two KNN scripts are copied from the [original v1.0.0 release](https://github.com/minhao12/KNNTrace-Listeria-dataset/tree/v1.0.0/scripts).

## Allele-profile matrices

| Matrix | Isolates | Loci |
| --- | ---: | ---: |
| [cgMLST training matrix](train_and_human_matrices/training_12840_cgmlst_1748.tsv) | 12,840 | 1,748 |
| [wgMLST training matrix](train_and_human_matrices/training_12840_wgmlst_3586.tsv) | 12,840 | 3,586 |
| [cgMLST matrix for human isolates (raw)](train_and_human_matrices/human_6292_cgmlst_1748_raw.tsv) | 6,292 | 1,748 |
| [wgMLST matrix for human isolates](train_and_human_matrices/human_6292_wgmlst_3586.tsv) | 6,292 | 3,586 |

The wgMLST training matrix is stored with Git LFS. If your checkout contains a Git LFS pointer for this file, run `git lfs pull` from the repository root after installing Git LFS.

Study data are also archived on [Zenodo](https://doi.org/10.5281/zenodo.20718829).

## Running the KNN models

The KNN scripts require R and the `data.table`, `caret`, `ggplot2`, `foreach`, `doParallel`, and `progress` packages. They retain the original filesystem paths. Before running them on another machine, update `input_file` and `output_dir` in `knn_cg.R` and `base_dir` in `knn_wg800.R` to point to the prepared input matrices and output locations. The wgMLST script expects a labeled matrix for each configured feature count.

## Ranking wgMLST loci by the missing-rate score

`rank_3586_missing_rate.R` requires R and `data.table`. Its first argument is the path to the original scoring R script defining `entropy_fun`, `minmax`, and `calc_one_locus`. The remaining arguments are the labeled 3,586-locus training matrix and an output prefix.

```sh
Rscript rank_3586_missing_rate.R "path/to/original_ranking.R" train_and_human_matrices/training_12840_wgmlst_3586.tsv ranked_3586_missing_rate
```

The ranking uses `final_score = core_score * missing_rate`. The command writes `ranked_3586_missing_rate_ranking.tsv` with the locus scores and ranks and `ranked_3586_missing_rate_matrix.tsv` with the allele columns in rank order.
