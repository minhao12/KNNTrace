# KNNTrace

R scripts for the k-nearest neighbors (KNN) models used in the *Listeria monocytogenes* source-attribution study.

| Script | Model |
| --- | --- |
| [knn_cg.R](knn_cg.R) | KNN model using the 1,748-locus cgMLST profiles |
| [knn_wg800.R](knn_wg800.R) | KNN models across wgMLST feature counts, including the final 800-locus model |

The scripts are copied from [the original v1.0.0 release](https://github.com/minhao12/KNNTrace-Listeria-dataset/tree/v1.0.0/scripts). Study data are archived at [10.5281/zenodo.20718829](https://doi.org/10.5281/zenodo.20718829).

The scripts require R and the `data.table`, `caret`, `ggplot2`, `foreach`, `doParallel`, and `progress` packages. They retain the original filesystem paths. Before running them on another machine, update `input_file` and `output_dir` in `knn_cg.R` and `base_dir` in `knn_wg800.R` to point to the prepared input matrices and output locations. The wgMLST script expects a labeled matrix for each configured feature count.
