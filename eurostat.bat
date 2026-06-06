@echo off
setlocal EnableDelayedExpansion

if "%~1"=="" (
    echo Usage: eurostat DATASET_NAME [tsv^|csv] [labels] [filter]
    echo Example: eurostat nama_10_gdp
    echo Example: eurostat nama_10_gdp tsv
    echo Example: eurostat nama_10_gdp csv
    echo Example: eurostat nama_10_gdp csv labels
    echo Example: eurostat nama_10_gdp csv "c[geo]=IE,DE&c[na_item]=B1G"
    echo Example: eurostat nama_10_gdp csv labels "c[geo]=IE,DE&c[na_item]=B1G"
    echo Example: eurostat DS-059331 csv "c[reporter]=IE&c[partner]=DE&c[product]=01"
    echo Example: eurostat DS-059331 csv labels "c[reporter]=IE&c[partner]=DE&c[product]=01"
    exit /b 1
)

if /I "%~1"=="help" (
    echo -----------------------------
    echo Eurostat Downloader: v.0.2.0
    echo Last updated: 06/06/2026
    echo Created by: Graeme Walsh
    echo -----------------------------
    echo.
    echo DESCRIPTION
    echo   Downloads Eurostat datasets via the Eurostat SDMX API and saves
    echo   them as TSV or CSV files in the current directory.
    echo.
    echo USAGE
    echo   eurostat ^<dataset^> [format] [labels] [filter]
    echo.
    echo ARGUMENTS
    echo   ^<dataset^>   Dataset identifier, e.g. nama_10_gdp or DS-059331
    echo   [format]    Output format: tsv ^(default^) or csv
    echo   [labels]    Include human-readable labels instead of codes ^(csv only^)
    echo               Write the word 'labels' as the third argument to enable
    echo   [filter]    URL-encoded filter string, e.g. "c[geo]=IE,DE&c[na_item]=B1G"
    echo               Required for DS ^(Comext^) datasets
    echo.
    echo EXAMPLES
    echo   eurostat nama_10_gdp
    echo   eurostat nama_10_gdp tsv
    echo   eurostat nama_10_gdp csv
    echo   eurostat nama_10_gdp csv labels
    echo   eurostat nama_10_gdp csv "c[geo]=IE,DE&c[na_item]=B1G"
    echo   eurostat nama_10_gdp csv labels "c[geo]=IE,DE&c[na_item]=B1G"
    echo   eurostat DS-059331 csv "c[reporter]=IE&c[partner]=DE&c[product]=01"
    echo   eurostat DS-059331 csv labels "c[reporter]=IE&c[partner]=DE&c[product]=01"
    echo.
    echo OUTPUT FILES
    echo   ^<dataset^>.tsv                  tsv, no filter
    echo   ^<dataset^>.csv                  csv, no labels, no filter
    echo   ^<dataset^>_labels.csv           csv, labels, no filter
    echo   ^<dataset^>_filtered.csv         csv, filter, no labels
    echo   ^<dataset^>_labels_filtered.csv  csv, labels + filter
    echo.
    echo NOTES
    echo   - TSV uses the SDMX 2.1 API; CSV uses the SDMX 3.0 API
    echo   - DS ^(Comext^) datasets require a filter. The API returns at most
    echo     5000 records and will be incomplete without one
    echo   - DS datasets do not support TSV format; use csv instead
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
    echo   --- TSV ^(SDMX 2.1^) ---
    echo   Reference: https://ec.europa.eu/eurostat/web/user-guides/data-browser/api-data-access/api-getting-started/sdmx2.1
    echo.
    echo   [Example 1] eurostat nama_10_gdp tsv
    echo   ^>  curl -L "https://ec.europa.eu/eurostat/api/dissemination/sdmx/2.1/data/nama_10_gdp?format=TSV" -o "nama_10_gdp.tsv"
    echo.
    echo -----------------------------
    echo.
    echo   --- CSV ^(SDMX 3.0^) ---
    echo   Reference: https://ec.europa.eu/eurostat/web/user-guides/data-browser/api-data-access/api-detailed-guidelines/sdmx3-0/data-query
    echo.
    echo   [Example 1] eurostat nama_10_gdp csv
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=csvdata" -o "nama_10_gdp.csv"
    echo.
    echo   [Example 2] eurostat nama_10_gdp csv labels
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=csvdata&labels=name" -o "nama_10_gdp_labels.csv"
    echo.
    echo   [Example 3] eurostat nama_10_gdp csv "c[geo]=IE,DE&c[na_item]=B1G"
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=csvdata&c[geo]=IE,DE&c[na_item]=B1G" -o "nama_10_gdp_filtered.csv"
    echo.
    echo   [Example 4] eurostat nama_10_gdp csv labels "c[geo]=IE,DE&c[na_item]=B1G"
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/dissemination/sdmx/3.0/data/dataflow/ESTAT/nama_10_gdp/1.0?format=csvdata&labels=name&c[geo]=IE,DE&c[na_item]=B1G" -o "nama_10_gdp_labels_filtered.csv"
    echo.
    echo -----------------------------
    echo.
    echo   --- DS / Comext ^(SDMX 3.0^) ---
    echo   Reference: https://ec.europa.eu/eurostat/web/user-guides/data-browser/api-data-access/api-detailed-guidelines/prefixed-datasets
    echo.
    echo   [Example 1] eurostat DS-059331 csv "c[reporter]=IE&c[partner]=DE&c[product]=01"
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/comext/dissemination/sdmx/3.0/data/dataflow/ESTAT/DS-059331/1.0?format=csvdata&c[reporter]=IE&c[partner]=DE&c[product]=01" -o "DS-059331_filtered.csv"
    echo.
    echo   [Example 2] eurostat DS-059331 csv labels "c[reporter]=IE&c[partner]=DE&c[product]=01"
    echo   ^>  curl -Lg "https://ec.europa.eu/eurostat/api/comext/dissemination/sdmx/3.0/data/dataflow/ESTAT/DS-059331/1.0?format=csvdata&labels=name&c[reporter]=IE&c[partner]=DE&c[product]=01" -o "DS-059331_labels_filtered.csv"
    exit /b

:download_logic
set "DATASET=%~1"
set "FORMAT=%~2"
set "ARG3=%~3"
set "ARG4=%~4"

echo -----------------------------
echo Eurostat Downloader: v.0.2.0
echo Last updated: 06/06/2026
echo -----------------------------
echo Dataset: !DATASET!

if "!FORMAT!"=="" set "FORMAT=tsv"

if /I "!FORMAT!"=="tsv" (
    set "DS_PREFIX=!DATASET:~0,3!"
    if /I "!DS_PREFIX!"=="DS-" (
        echo Error: DS/comext datasets do not support TSV format. Use CSV instead.
        exit /b 1
    )

    echo API: SDMX 2.1
    echo Method: curl
    echo Output: TSV
    echo -----------------------------

    curl -L "https://ec.europa.eu/eurostat/api/dissemination/sdmx/2.1/data/!DATASET!?format=TSV" -o "!DATASET!.tsv"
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

    set "URL=!BASE_URL!/!DATASET!/1.0?format=csvdata"
    set "OUT=!DATASET!.csv"
    set "FILTER="

    if /I "!ARG3!"=="labels" (
        set "URL=!URL!&labels=name"
        set "OUT=!DATASET!_labels.csv"
        set "FILTER=!ARG4!"
    ) else (
        set "FILTER=!ARG3!"
    )

    if /I "!DS_PREFIX!"=="DS-" if "!FILTER!"=="" (
        echo Error: DS/comext datasets require a filter e.g. "c[product]=0019&c[reporter]=IE"
        echo The API returns at most 5000 records; without a filter the download will be incomplete.
        exit /b 1
    )

    if not "!FILTER!"=="" (
        set "URL=!URL!&!FILTER!"

        if /I "!ARG3!"=="labels" (
            set "OUT=!DATASET!_labels_filtered.csv"
        ) else (
            set "OUT=!DATASET!_filtered.csv"
        )
    )

    curl -Lg "!URL!" -o "!OUT!"
    exit /b
)

echo Unknown format: !FORMAT!
echo Valid formats are: tsv or csv
exit /b 1
