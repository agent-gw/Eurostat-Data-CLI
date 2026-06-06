# Eurostat Downloader

A Windows command-line tool for downloading Eurostat datasets via the SDMX API and saving them as TSV or CSV files.

**Version:** 0.2.0  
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
eurostat <dataset> [format] [labels] [filter]
```

| Argument | Description |
|---|---|
| `<dataset>` | Dataset identifier, e.g. `nama_10_gdp` or `DS-059331` |
| `[format]` | Output format: `tsv` (default) or `csv` |
| `[labels]` | Write `labels` as the third argument to include human-readable labels instead of codes (CSV only) |
| `[filter]` | URL-encoded filter string, e.g. `"c[geo]=IE,DE&c[na_item]=B1G"`. Required for DS (Comext) datasets |

---

## Examples

```cmd
:: Download a dataset as TSV (default)
eurostat nama_10_gdp

:: Download as TSV explicitly
eurostat nama_10_gdp tsv

:: Download as CSV
eurostat nama_10_gdp csv

:: Download as CSV with human-readable labels
eurostat nama_10_gdp csv labels

:: Download as CSV with a filter
eurostat nama_10_gdp csv "c[geo]=IE,DE&c[na_item]=B1G"

:: Download as CSV with labels and a filter
eurostat nama_10_gdp csv labels "c[geo]=IE,DE&c[na_item]=B1G"

:: Download a Comext (DS) dataset with a filter
eurostat DS-059331 csv "c[reporter]=IE&c[partner]=DE&c[product]=01"

:: Download a Comext (DS) dataset with labels and a filter
eurostat DS-059331 csv labels "c[reporter]=IE&c[partner]=DE&c[product]=01"
```

---

## Output files

Files are saved in the **current working directory**.

| Arguments | Output filename |
|---|---|
| `tsv` (or no format) | `<dataset>.tsv` |
| `csv` | `<dataset>.csv` |
| `csv labels` | `<dataset>_labels.csv` |
| `csv "<filter>"` | `<dataset>_filtered.csv` |
| `csv labels "<filter>"` | `<dataset>_labels_filtered.csv` |

---

## Notes

- **TSV** uses the SDMX 2.1 API; **CSV** uses the SDMX 3.0 API.
- DS (Comext) datasets require a filter — the API returns at most 5000 records and the download will be incomplete without one.
- DS datasets do not support TSV format; use `csv` instead.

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
