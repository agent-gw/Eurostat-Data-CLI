# Eurostat Data CLI

A Windows command-line (CLI) tool for downloading Eurostat datasets via the SDMX 3.0 API, saving them as TSV, CSV, or JSON files.

**Version:** 0.1.0  
**Author:** Graeme Walsh

---

## Requirements

- Windows (CMD or PowerShell)
- `curl` — bundled with Windows 10 version 1803 and later / Windows 11. If unavailable, download from [curl.se](https://curl.se/windows/).

---

## Installation

### Option A — Run from the current directory

Copy `eurostat.bat` into your working folder. You can then call it directly from CMD:

```cmd
eurostat nama_10_gdp csv
```

### Option B — Add to PATH (run from anywhere)

1. Copy `eurostat.bat` to a permanent folder, for example `C:\Scripts`.
2. Open **Start** and search for **"Edit the system environment variables"**.
3. Click **Environment Variables**.
4. Under **User variables**, select **Path** and click **Edit**.
5. Click **New** and enter the path to your folder, e.g. `C:\Scripts`.
6. Click **OK** on all dialogs to save.
7. Open a **new** CMD or PowerShell window — the change takes effect immediately in new windows.

You can now run `eurostat` from any directory.

---

## Usage

```
eurostat <dataset> [format] [labels] [flags] [filter]
```

| Argument | Description |
|---|---|
| `<dataset>` | Dataset identifier, e.g. `nama_10_gdp` or `DS-059331` |
| `[format]` | Output format: `tsv` (default), `csv`, or `json` |
| `[labels]` | Include human-readable labels (CSV only; not supported for JSON). `labels` adds a separate label column next to each code column (`labels=name`). `labels-both` merges code and label into one column, e.g. `"IE: Ireland"` (`labels=both`) |
| `[flags]` | Write `flags` to include observation flags in the output (e.g. `p` for provisional). Omitted by default — clean numeric values are returned |
| `[filter]` | URL-encoded filter string, e.g. `"c[geo]=IE,DE&c[na_item]=B1G"`. Required for DS (Comext) datasets |

---

## Examples

```cmd
:: Download a dataset as TSV (default, no flags)
eurostat nama_10_gdp

:: Download as TSV explicitly
eurostat nama_10_gdp tsv

:: Download as TSV including observation flags
eurostat nama_10_gdp tsv flags

:: Download as TSV with a filter
eurostat nama_10_gdp tsv "c[geo]=IE,DE&c[na_item]=B1G"

:: Download as TSV with flags and a filter
eurostat nama_10_gdp tsv flags "c[geo]=IE,DE&c[na_item]=B1G"

:: Download as CSV
eurostat nama_10_gdp csv

:: Download as CSV including observation flags
eurostat nama_10_gdp csv flags

:: Download as CSV with human-readable labels (separate label columns)
eurostat nama_10_gdp csv labels

:: Download as CSV with labels and flags
eurostat nama_10_gdp csv labels flags

:: Download as CSV with merged code+label columns ("IE: Ireland")
eurostat nama_10_gdp csv labels-both

:: Download as CSV with merged code+label columns and flags
eurostat nama_10_gdp csv labels-both flags

:: Download as CSV with merged code+label columns and a filter
eurostat nama_10_gdp csv labels-both "c[geo]=IE,DE&c[na_item]=B1G"

:: Download as CSV with a filter
eurostat nama_10_gdp csv "c[geo]=IE,DE&c[na_item]=B1G"

:: Download as CSV with flags and a filter
eurostat nama_10_gdp csv flags "c[geo]=IE,DE&c[na_item]=B1G"

:: Download as CSV with labels and a filter
eurostat nama_10_gdp csv labels "c[geo]=IE,DE&c[na_item]=B1G"

:: Download as CSV with labels, flags, and a filter
eurostat nama_10_gdp csv labels flags "c[geo]=IE,DE&c[na_item]=B1G"

:: Download as JSON
eurostat nama_10_gdp json

:: Download as JSON with a filter
eurostat nama_10_gdp json "c[geo]=IE,DE&c[na_item]=B1G"

:: Download a Comext (DS) dataset as CSV with a filter
eurostat DS-059331 csv "c[reporter]=IE&c[partner]=DE&c[product]=01"

:: Download a Comext (DS) dataset as CSV with labels and a filter
eurostat DS-059331 csv labels "c[reporter]=IE&c[partner]=DE&c[product]=01"

:: Download a Comext (DS) dataset as JSON with a filter
eurostat DS-059331 json "c[reporter]=IE&c[partner]=DE&c[product]=01"
```

---

## Output files

Files are saved in the **current working directory**.

| Arguments | Output filename |
|---|---|
| `tsv` (or no format) | `<dataset>.tsv` |
| `tsv flags` | `<dataset>_flags.tsv` |
| `tsv "<filter>"` | `<dataset>_filtered.tsv` |
| `tsv flags "<filter>"` | `<dataset>_flags_filtered.tsv` |
| `csv` | `<dataset>.csv` |
| `csv flags` | `<dataset>_flags.csv` |
| `csv labels` | `<dataset>_labels.csv` |
| `csv labels flags` | `<dataset>_labels_flags.csv` |
| `csv labels-both` | `<dataset>_labels_both.csv` |
| `csv labels-both flags` | `<dataset>_labels_both_flags.csv` |
| `csv "<filter>"` | `<dataset>_filtered.csv` |
| `csv flags "<filter>"` | `<dataset>_flags_filtered.csv` |
| `csv labels "<filter>"` | `<dataset>_labels_filtered.csv` |
| `csv labels flags "<filter>"` | `<dataset>_labels_flags_filtered.csv` |
| `csv labels-both "<filter>"` | `<dataset>_labels_both_filtered.csv` |
| `csv labels-both flags "<filter>"` | `<dataset>_labels_both_flags_filtered.csv` |
| `json` | `<dataset>.json` |
| `json flags` | `<dataset>_flags.json` |
| `json "<filter>"` | `<dataset>_filtered.json` |
| `json flags "<filter>"` | `<dataset>_flags_filtered.json` |

---

## Notes

- **TSV**, **CSV**, and **JSON** all use the SDMX 3.0 API.
- Observation flags (e.g. `p` for provisional, `e` for estimated) are **omitted by default** — `&attributes=none&measures=all` is appended to all API calls. Add `flags` as an argument to include them.
- DS (Comext) datasets require a filter — the API returns at most 5000 records and the download will be incomplete without one.
- DS datasets do not support TSV format; use `csv` or `json` instead.
- TSV format does not support the `labels` or `labels-both` options (API limitation); use `csv` if labels are required.
- JSON format does not support the `labels` or `labels-both` options; a warning is printed and the download proceeds without labels.

---

## File sizes

Format and label options have a significant impact on output file size. TSV is the most compact format; adding labels in CSV can increase file size by 4× or more compared to plain CSV. For a detailed comparison using the `nama_10_gdp` dataset, see [File sizes](FILE_SIZES.md).

---

## Built-in help

```cmd
:: Show usage summary and argument reference
eurostat help

:: Show API details and equivalent curl commands
eurostat help --api
```

---

## License

MIT License — see [LICENSE](LICENSE) for details.

Copyright (c) 2026 Graeme Walsh
