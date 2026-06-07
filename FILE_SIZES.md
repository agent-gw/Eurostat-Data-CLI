# File sizes

Output file size depends heavily on format, label options, and whether a filter is applied. This page documents a representative experiment using the `nama_10_gdp` dataset (National accounts aggregate data), downloaded in full with no filter applied.

## Full dataset — nama_10_gdp (no filter)

| Arguments | Output file | Size |
|---|---|---|
| (default) | `nama_10_gdp.tsv` | 10.4 MB |
| `tsv flags` | `nama_10_gdp_flags.tsv` | 11.5 MB |
| `json` | `nama_10_gdp.json` | 17.7 MB |
| `json flags` | `nama_10_gdp_flags.json` | 18.1 MB |
| `csv` | `nama_10_gdp.csv` | 70.8 MB |
| `csv flags` | `nama_10_gdp_flags.csv` | 73.0 MB |
| `csv labels-both` | `nama_10_gdp_labels_both.csv` | 196.6 MB |
| `csv labels-both flags` | `nama_10_gdp_labels_both_flags.csv` | 199.2 MB |
| `csv labels` | `nama_10_gdp_labels.csv` | 298.5 MB |
| `csv labels flags` | `nama_10_gdp_labels_flags.csv` | 303.2 MB |

## Filtered dataset — nama_10_gdp (`c[geo]=IE,DE&c[na_item]=B1G`)

Applying a filter reduces the download to only the matching observations. The same format and label rules apply, but the resulting files are a small fraction of the full dataset size.

| Arguments | Output file | Size |
|---|---|---|
| `tsv "<filter>"` | `nama_10_gdp_filtered.tsv` | 21 KB |
| `tsv flags "<filter>"` | `nama_10_gdp_flags_filtered.tsv` | 23 KB |
| `json "<filter>"` | `nama_10_gdp_filtered.json` | 36 KB |
| `csv "<filter>"` | `nama_10_gdp_filtered.csv` | 134 KB |
| `csv flags "<filter>"` | `nama_10_gdp_flags_filtered.csv` | 138 KB |
| `csv labels-both "<filter>"` | `nama_10_gdp_labels_both_filtered.csv` | 331 KB |
| `csv labels "<filter>"` | `nama_10_gdp_labels_filtered.csv` | 527 KB |
| `csv labels flags "<filter>"` | `nama_10_gdp_labels_flags_filtered.csv` | 538 KB |

## Why sizes differ

- **TSV vs CSV**: TSV uses a wide format (one row per time series, years as columns) so it is compact. CSV uses a long format (one row per observation), which is more flexible but generates many more rows.
- **JSON vs TSV**: JSON is structured and includes field names in every record, making it larger than TSV despite covering the same data.
- **`labels`**: Adds a separate label column alongside every code column. For a dataset with many dimension columns this roughly doubles the number of columns, which is why `csv labels` is ~4× the size of plain `csv`.
- **`labels-both`**: Merges code and label into a single column (e.g. `"IE: Ireland"`), which is more compact than `labels` but still larger than plain codes.
- **`flags`**: Adds an observation flags column. The overhead is modest — typically 2–4% larger than the equivalent file without flags.
