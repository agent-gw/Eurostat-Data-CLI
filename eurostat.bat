@echo off
setlocal EnableDelayedExpansion

if "%~1"=="" (
    echo Usage: eurostat DATASET_NAME [tsv^|csv^|json] [labels] [flags] [filter]
    echo Example: eurostat nama_10_gdp
    echo Example: eurostat nama_10_gdp tsv
    echo Example: eurostat nama_10_gdp tsv flags
    echo Example: eurostat nama_10_gdp tsv "c[geo]=IE,DE&c[na_item]=B1G"
    echo Example: eurostat nama_10_gdp tsv flags "c[geo]=IE,DE&c[na_item]=B1G"
    echo Example: eurostat nama_10_gdp csv
    echo Example: eurostat nama_10_gdp csv flags
    echo Example: eurostat nama_10_gdp csv labels
    echo Example: eurostat nama_10_gdp csv labels flags
    echo Example: eurostat nama_10_gdp csv labels-both
    echo Example: eurostat nama_10_gdp csv labels-both flags
    echo Example: eurostat nama_10_gdp csv labels-both "c[geo]=IE,DE&c[na_item]=B1G"
    echo Example: eurostat nama_10_gdp csv "c[geo]=IE,DE&c[na_item]=B1G"
    echo Example: eurostat nama_10_gdp csv flags "c[geo]=IE,DE&c[na_item]=B1G"
    echo Example: eurostat nama_10_gdp csv labels "c[geo]=IE,DE&c[na_item]=B1G"
    echo Example: eurostat nama_10_gdp csv labels flags "c[geo]=IE,DE&c[na_item]=B1G"
    echo Example: eurostat nama_10_gdp json
    echo Example: eurostat nama_10_gdp json flags
    echo Example: eurostat nama_10_gdp json "c[geo]=IE,DE&c[na_item]=B1G"
    echo Example: eurostat DS-059331 csv "c[reporter]=IE&c[partner]=DE&c[product]=01"
    echo Example: eurostat DS-059331 csv labels "c[reporter]=IE&c[partner]=DE&c[product]=01"
    echo Example: eurostat DS-059331 json "c[reporter]=IE&c[partner]=DE&c[product]=01"
    exit /b 1
)

if /I "%~1"=="help" (
    echo -----------------------------
    echo Eurostat Data CLI: v.0.1.0
    echo Last updated: 07/06/2026
    echo Created by: Graeme Walsh
    echo -----------------------------
    echo.
    echo DESCRIPTION
    echo   Downloads Eurostat datasets via the Eurostat SDMX 3.0 API and saves
    echo   them as TSV, CSV, or JSON files in the current directory.
    echo.
    echo USAGE
    echo   eurostat ^<dataset^> [format] [labels] [flags] [filter]
    echo.
    echo ARGUMENTS
    echo   ^<dataset^>   Dataset identifier, e.g. nama_10_gdp or DS-059331
    echo   [format]    Output format: tsv ^(default^), csv, or json
    echo   [labels]    Include human-readable labels alongside codes ^(csv only^)
    echo               'labels'      adds a separate label column next to each code column
    echo               'labels-both' merges code and label into one column ^("code: label"^)
    echo               Note: labels options are not supported for json format
    echo   [flags]     Include observation flags in output ^(e.g. "p" for provisional^)
    echo               Omitted by default; write 'flags' to enable
    echo               Applies to tsv, csv, and json formats
    echo   [filter]    URL-encoded filter string, e.g. "c[geo]=IE,DE&c[na_item]=B1G"
    echo               Required for DS ^(Comext^) datasets
    echo.
    echo EXAMPLES
    echo   eurostat nama_10_gdp
    echo   eurostat nama_10_gdp tsv
    echo   eurostat nama_10_gdp tsv flags
    echo   eurostat nama_10_gdp tsv "c[geo]=IE,DE&c[na_item]=B1G"
    echo   eurostat nama_10_gdp tsv flags "c[geo]=IE,DE&c[na_item]=B1G"
    echo   eurostat nama_10_gdp csv
    echo   eurostat nama_10_gdp csv flags
    echo   eurostat nama_10_gdp csv labels
    echo   eurostat nama_10_gdp csv labels flags
    echo   eurostat nama_10_gdp csv labels-both
    echo   eurostat nama_10_gdp csv labels-both flags
    echo   eurostat nama_10_gdp csv labels-both "c[geo]=IE,DE&c[na_item]=B1G"
    echo   eurostat nama_10_gdp csv "c[geo]=IE,DE&c[na_item]=B1G"
    echo   eurostat nama_10_gdp csv flags "c[geo]=IE,DE&c[na_item]=B1G"
    echo   eurostat nama_10_gdp csv labels "c[geo]=IE,DE&c[na_item]=B1G"
    echo   eurostat nama_10_gdp csv labels flags "c[geo]=IE,DE&c[na_item]=B1G"
    echo   eurostat nama_10_gdp json
    echo   eurostat nama_10_gdp json flags
    echo   eurostat nama_10_gdp json "c[geo]=IE,DE&c[na_item]=B1G"
    echo   eurostat DS-059331 csv "c[reporter]=IE&c[partner]=DE&c[product]=01"
    echo   eurostat DS-059331 csv labels "c[reporter]=IE&c[partner]=DE&c[product]=01"
    echo   eurostat DS-059331 json "c[reporter]=IE&c[partner]=DE&c[product]=01"
    echo.
    echo OUTPUT FILES
    echo   ^<dataset^>.tsv                        tsv, no filter
    echo   ^<dataset^>_flags.tsv                  tsv, flags
    echo   ^<dataset^>_filtered.tsv               tsv, with filter
    echo   ^<dataset^>_flags_filtered.tsv         tsv, flags + filter
    echo   ^<dataset^>.csv                        csv, no labels, no filter
    echo   ^<dataset^>_flags.csv                  csv, flags
    echo   ^<dataset^>_labels.csv                       csv, labels, no filter
    echo   ^<dataset^>_labels_flags.csv               csv, labels + flags
    echo   ^<dataset^>_labels_both.csv                csv, labels-both, no filter
    echo   ^<dataset^>_labels_both_flags.csv          csv, labels-both + flags
    echo   ^<dataset^>_filtered.csv                   csv, filter, no labels
    echo   ^<dataset^>_flags_filtered.csv             csv, flags + filter
    echo   ^<dataset^>_labels_filtered.csv            csv, labels + filter
    echo   ^<dataset^>_labels_flags_filtered.csv      csv, labels + flags + filter
    echo   ^<dataset^>_labels_both_filtered.csv       csv, labels-both + filter
    echo   ^<dataset^>_labels_both_flags_filtered.csv csv, labels-both + flags + filter
    echo   ^<dataset^>.json                       json, no filter
    echo   ^<dataset^>_flags.json                 json, flags
    echo   ^<dataset^>_filtered.json              json, filter
    echo   ^<dataset^>_flags_filtered.json        json, flags + filter
    echo.
    echo NOTES
    echo   - TSV, CSV, and JSON all use the SDMX 3.0 API
    echo   - Observation flags ^(e.g. "p" provisional, "e" estimated^) are omitted
    echo     by default ^("&attributes=none&measures=all" is appended to all API calls^)
    echo   - Add 'flags' as an argument to include observation flags in the output
    echo   - DS ^(Comext^) datasets require a filter. The API returns at most
    echo     5000 records and will be incomplete without one
    echo   - DS datasets do not support TSV format; use csv or json instead
    echo   - TSV format does not support the labels or labels-both options ^(API
    echo     limitation^); use csv if labels are required
    echo   - JSON format does not support the labels or labels-both options; a
    echo     warning is printed and the download proceeds without labels
    echo   - The -g flag is passed to curl to prevent shell glob expansion
    echo     of brackets in filter strings
    echo.
    if /I "%~2"=="--api" goto :show_api
    if /I "%~2"=="api" goto :show_api
    echo   Run 'eurostat help --api' for API details and curl examples.
    exit /b
)
goto :download_logic

:show_api
    echo API DETAILS
    echo -----------------------------
    echo.
    echo   --- TSV ^(SDMX 3.0^) ---
    echo   Reference: https://ec.europa.eu/eurostat/web/user-guides/data-browser/api-data-access/api-detailed-guidelines/sdmx3-0/data-query
    echo.
    echo   Default ^(no flags^):
    echo   [Example 1] eurostat nama_10_gdp tsv
    echo   ^>  curl -L "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=TSV&attributes=none&measures=all" -o "nama_10_gdp.tsv"
    echo.
    echo   [Example 2] eurostat nama_10_gdp tsv "c[geo]=IE,DE&c[na_item]=B1G"
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=TSV&attributes=none&measures=all&c[geo]=IE,DE&c[na_item]=B1G" -o "nama_10_gdp_filtered.tsv"
    echo.
    echo   With flags:
    echo   [Example 3] eurostat nama_10_gdp tsv flags
    echo   ^>  curl -L "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=TSV" -o "nama_10_gdp_flags.tsv"
    echo.
    echo   [Example 4] eurostat nama_10_gdp tsv flags "c[geo]=IE,DE&c[na_item]=B1G"
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=TSV&c[geo]=IE,DE&c[na_item]=B1G" -o "nama_10_gdp_flags_filtered.tsv"
    echo.
    echo -----------------------------
    echo.
    echo   --- CSV ^(SDMX 3.0^) ---
    echo   Reference: https://ec.europa.eu/eurostat/web/user-guides/data-browser/api-data-access/api-detailed-guidelines/sdmx3-0/data-query
    echo.
    echo   Default ^(no flags^):
    echo   [Example 1] eurostat nama_10_gdp csv
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=csvdata&attributes=none&measures=all" -o "nama_10_gdp.csv"
    echo.
    echo   [Example 2] eurostat nama_10_gdp csv labels
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=csvdata&labels=name&attributes=none&measures=all" -o "nama_10_gdp_labels.csv"
    echo.
    echo   [Example 3] eurostat nama_10_gdp csv labels-both
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=csvdata&labels=both&attributes=none&measures=all" -o "nama_10_gdp_labels_both.csv"
    echo.
    echo   [Example 4] eurostat nama_10_gdp csv "c[geo]=IE,DE&c[na_item]=B1G"
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=csvdata&attributes=none&measures=all&c[geo]=IE,DE&c[na_item]=B1G" -o "nama_10_gdp_filtered.csv"
    echo.
    echo   [Example 5] eurostat nama_10_gdp csv labels "c[geo]=IE,DE&c[na_item]=B1G"
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=csvdata&labels=name&attributes=none&measures=all&c[geo]=IE,DE&c[na_item]=B1G" -o "nama_10_gdp_labels_filtered.csv"
    echo.
    echo   With flags:
    echo   [Example 6] eurostat nama_10_gdp csv flags
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=csvdata" -o "nama_10_gdp_flags.csv"
    echo.
    echo -----------------------------
    echo.
    echo   --- DS / Comext ^(SDMX 3.0^) ---
    echo   Reference: https://ec.europa.eu/eurostat/web/user-guides/data-browser/api-data-access/api-detailed-guidelines/prefixed-datasets
    echo.
    echo   Default ^(no flags^):
    echo   [Example 1] eurostat DS-059331 csv "c[reporter]=IE&c[partner]=DE&c[product]=01"
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/comext/dissemination/sdmx/3.0/data/dataflow/ESTAT/DS-059331/1.0?format=csvdata&attributes=none&measures=all&c[reporter]=IE&c[partner]=DE&c[product]=01" -o "DS-059331_filtered.csv"
    echo.
    echo   [Example 2] eurostat DS-059331 csv labels "c[reporter]=IE&c[partner]=DE&c[product]=01"
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/comext/dissemination/sdmx/3.0/data/dataflow/ESTAT/DS-059331/1.0?format=csvdata&labels=name&attributes=none&measures=all&c[reporter]=IE&c[partner]=DE&c[product]=01" -o "DS-059331_labels_filtered.csv"
    echo.
    echo -----------------------------
    echo.
    echo   --- JSON ^(SDMX 3.0^) ---
    echo   Reference: https://ec.europa.eu/eurostat/web/user-guides/data-browser/api-data-access/api-detailed-guidelines/sdmx3-0/data-query
    echo   Note: labels option is not supported for JSON format.
    echo.
    echo   Default ^(no flags^):
    echo   [Example 1] eurostat nama_10_gdp json
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=json&attributes=none&measures=all" -o "nama_10_gdp.json"
    echo.
    echo   [Example 2] eurostat nama_10_gdp json "c[geo]=IE,DE&c[na_item]=B1G"
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=json&attributes=none&measures=all&c[geo]=IE,DE&c[na_item]=B1G" -o "nama_10_gdp_filtered.json"
    echo.
    echo   [Example 3] eurostat DS-059331 json "c[reporter]=IE&c[partner]=DE&c[product]=01"
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/comext/dissemination/sdmx/3.0/data/dataflow/ESTAT/DS-059331/1.0?format=json&attributes=none&measures=all&c[reporter]=IE&c[partner]=DE&c[product]=01" -o "DS-059331_filtered.json"
    echo.
    echo   With flags:
    echo   [Example 4] eurostat nama_10_gdp json flags
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=json" -o "nama_10_gdp_flags.json"
    exit /b

:download_logic
set "DATASET=%~1"
set "FORMAT=%~2"
set "ARG3=%~3"
set "ARG4=%~4"
set "ARG5=%~5"

echo -----------------------------
echo Eurostat Data CLI: v.0.1.0
echo Last updated: 07/06/2026
echo -----------------------------
echo Dataset: !DATASET!

if "!FORMAT!"=="" set "FORMAT=tsv"

if /I "!FORMAT!"=="tsv" (
    set "DS_PREFIX=!DATASET:~0,3!"
    if /I "!DS_PREFIX!"=="DS-" (
        echo Error: DS/comext datasets do not support TSV format. Use CSV instead.
        exit /b 1
    )

    echo API: SDMX 3.0
    echo Method: curl
    echo Output: TSV
    echo -----------------------------

    set "INCLUDE_FLAGS="
    set "FILTER="

    if /I "!ARG3!"=="flags" (
        set "INCLUDE_FLAGS=yes"
        set "FILTER=!ARG4!"
    ) else (
        set "FILTER=!ARG3!"
    )

    set "TSV_URL=https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/!DATASET!/1.0?format=TSV"
    set "TSV_OUT=!DATASET!.tsv"

    if defined INCLUDE_FLAGS (
        set "TSV_OUT=!DATASET!_flags.tsv"
    ) else (
        set "TSV_URL=!TSV_URL!&attributes=none&measures=all"
    )

    if not "!FILTER!"=="" (
        set "TSV_URL=!TSV_URL!&!FILTER!"
        if defined INCLUDE_FLAGS (
            set "TSV_OUT=!DATASET!_flags_filtered.tsv"
        ) else (
            set "TSV_OUT=!DATASET!_filtered.tsv"
        )
    )

    curl -Lg "!TSV_URL!" -o "!TSV_OUT!"
    exit /b
)

if /I "!FORMAT!"=="csv" (
    echo API: SDMX 3.0
    echo Method: curl
    echo Output: CSV
    echo -----------------------------

    set "DS_PREFIX=!DATASET:~0,3!"
    if /I "!DS_PREFIX!"=="DS-" (
        set "BASE_URL=https://ec.europa.eu/eurostat/api/comext/dissemination/sdmx/3.0/data/dataflow/ESTAT"
    ) else (
        set "BASE_URL=https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT"
    )

    set "LABELS="
    set "INCLUDE_FLAGS="
    set "FILTER="

    if /I "!ARG3!"=="labels" (
        set "LABELS=name"
        if /I "!ARG4!"=="flags" (
            set "INCLUDE_FLAGS=yes"
            set "FILTER=!ARG5!"
        ) else (
            set "FILTER=!ARG4!"
        )
    ) else if /I "!ARG3!"=="labels-both" (
        set "LABELS=both"
        if /I "!ARG4!"=="flags" (
            set "INCLUDE_FLAGS=yes"
            set "FILTER=!ARG5!"
        ) else (
            set "FILTER=!ARG4!"
        )
    ) else if /I "!ARG3!"=="flags" (
        set "INCLUDE_FLAGS=yes"
        set "FILTER=!ARG4!"
    ) else (
        set "FILTER=!ARG3!"
    )

    set "URL=!BASE_URL!/!DATASET!/1.0?format=csvdata"
    set "OUT=!DATASET!.csv"

    if "!LABELS!"=="name" set "URL=!URL!&labels=name"
    if "!LABELS!"=="both" set "URL=!URL!&labels=both"
    if not defined INCLUDE_FLAGS (
        set "URL=!URL!&attributes=none&measures=all"
    )

    if /I "!DS_PREFIX!"=="DS-" if "!FILTER!"=="" (
        echo Error: DS/comext datasets require a filter e.g. "c[product]=0019&c[reporter]=IE"
        echo The API returns at most 5000 records; without a filter the download will be incomplete.
        exit /b 1
    )

    if not "!FILTER!"=="" (
        set "URL=!URL!&!FILTER!"
        if "!LABELS!"=="name" (
            if defined INCLUDE_FLAGS (
                set "OUT=!DATASET!_labels_flags_filtered.csv"
            ) else (
                set "OUT=!DATASET!_labels_filtered.csv"
            )
        ) else if "!LABELS!"=="both" (
            if defined INCLUDE_FLAGS (
                set "OUT=!DATASET!_labels_both_flags_filtered.csv"
            ) else (
                set "OUT=!DATASET!_labels_both_filtered.csv"
            )
        ) else (
            if defined INCLUDE_FLAGS (
                set "OUT=!DATASET!_flags_filtered.csv"
            ) else (
                set "OUT=!DATASET!_filtered.csv"
            )
        )
    ) else (
        if "!LABELS!"=="name" (
            if defined INCLUDE_FLAGS (
                set "OUT=!DATASET!_labels_flags.csv"
            ) else (
                set "OUT=!DATASET!_labels.csv"
            )
        ) else if "!LABELS!"=="both" (
            if defined INCLUDE_FLAGS (
                set "OUT=!DATASET!_labels_both_flags.csv"
            ) else (
                set "OUT=!DATASET!_labels_both.csv"
            )
        ) else (
            if defined INCLUDE_FLAGS set "OUT=!DATASET!_flags.csv"
        )
    )

    curl -Lg "!URL!" -o "!OUT!"
    exit /b
)

if /I "!FORMAT!"=="json" (
    echo API: SDMX 3.0
    echo Method: curl
    echo Output: JSON
    echo -----------------------------

    set "DS_PREFIX=!DATASET:~0,3!"
    if /I "!DS_PREFIX!"=="DS-" (
        set "BASE_URL=https://ec.europa.eu/eurostat/api/comext/dissemination/sdmx/3.0/data/dataflow/ESTAT"
    ) else (
        set "BASE_URL=https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT"
    )

    set "INCLUDE_FLAGS="
    set "FILTER="

    if /I "!ARG3!"=="labels" (
        echo Warning: labels option is not supported for JSON format. Proceeding without labels.
        if /I "!ARG4!"=="flags" (
            set "INCLUDE_FLAGS=yes"
            set "FILTER=!ARG5!"
        ) else (
            set "FILTER=!ARG4!"
        )
    ) else if /I "!ARG3!"=="labels-both" (
        echo Warning: labels-both option is not supported for JSON format. Proceeding without labels.
        if /I "!ARG4!"=="flags" (
            set "INCLUDE_FLAGS=yes"
            set "FILTER=!ARG5!"
        ) else (
            set "FILTER=!ARG4!"
        )
    ) else if /I "!ARG3!"=="flags" (
        set "INCLUDE_FLAGS=yes"
        set "FILTER=!ARG4!"
    ) else (
        set "FILTER=!ARG3!"
    )

    set "URL=!BASE_URL!/!DATASET!/1.0?format=json"
    set "OUT=!DATASET!.json"

    if defined INCLUDE_FLAGS (
        set "OUT=!DATASET!_flags.json"
    ) else (
        set "URL=!URL!&attributes=none&measures=all"
    )

    if /I "!DS_PREFIX!"=="DS-" if "!FILTER!"=="" (
        echo Error: DS/comext datasets require a filter e.g. "c[product]=0019&c[reporter]=IE"
        echo The API returns at most 5000 records; without a filter the download will be incomplete.
        exit /b 1
    )

    if not "!FILTER!"=="" (
        set "URL=!URL!&!FILTER!"
        if defined INCLUDE_FLAGS (
            set "OUT=!DATASET!_flags_filtered.json"
        ) else (
            set "OUT=!DATASET!_filtered.json"
        )
    )

    curl -Lg "!URL!" -o "!OUT!"
    exit /b
)

echo Unknown format: !FORMAT!
echo Valid formats are: tsv, csv, or json
exit /b 1
