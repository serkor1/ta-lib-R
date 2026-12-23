# Print An TA Object

Method for printing an TA object.

## Usage

``` r
# S3 method for class 'TA'
print(x, fmt, ..., show.rows = 10, max.rows = 100)
```

## Arguments

- x:

  An TA object.

- fmt:

  Passed to [`format()`](https://rdrr.io/r/base/format.html) to format
  the time index.

- ...:

  Arguments passed to other methods.

- show.rows:

  The number of first and last rows to print if the number of rows is
  truncated (default 10, or `getOption("talib.print.show.rows")`).

- max.rows:

  The output will contain at most `max.rows` rows before being truncated
  (default 100, or `getOption("talib.print.max.rows")`).

## Value

Returns `x` invisibly.

## See also

Other Utility:
[`lookback()`](https://serkor1.github.io/ta-lib-R/reference/lookback.md),
[`maType`](https://serkor1.github.io/ta-lib-R/reference/maType.md)

## Author

Serkan Korkmaz

## Examples

``` r

indicator <- talib:::bollingerBands(
    talib::BTC
)

# output is truncated and shows first and last 10 observations
print(indicator)
#>                     UpperBand MiddleBand LowerBand
#> 2024-01-01 01:00:00        NA         NA        NA
#> 2024-01-02 01:00:00        NA         NA        NA
#> 2024-01-03 01:00:00        NA         NA        NA
#> 2024-01-04 01:00:00        NA         NA        NA
#> 2024-01-05 01:00:00        NA         NA        NA
#> 2024-01-06 01:00:00        NA         NA        NA
#> 2024-01-07 01:00:00        NA         NA        NA
#> 2024-01-08 01:00:00        NA         NA        NA
#> 2024-01-09 01:00:00        NA         NA        NA
#> 2024-01-10 01:00:00        NA         NA        NA
#>                 ...                               
#> 2024-12-22 01:00:00  105907.1   99756.04  93604.96
#> 2024-12-23 01:00:00  106010.9   99698.68  93386.43
#> 2024-12-24 01:00:00  106008.1   99690.50  93372.95
#> 2024-12-25 01:00:00  106009.5   99805.72  93601.97
#> 2024-12-26 01:00:00  106053.7   99594.80  93135.86
#> 2024-12-27 01:00:00  106179.5   99305.69  92431.90
#> 2024-12-28 01:00:00  106051.3   99002.74  91954.18
#> 2024-12-29 01:00:00  106223.8   98814.94  91406.11
#> 2024-12-30 01:00:00  106452.7   98613.30  90773.93
#> 2024-12-31 01:00:00  106283.3   98223.05  90162.77

# show the first and last 5 observations
print(indicator, show.rows = 5)
#>                     UpperBand MiddleBand LowerBand
#> 2024-01-01 01:00:00        NA         NA        NA
#> 2024-01-02 01:00:00        NA         NA        NA
#> 2024-01-03 01:00:00        NA         NA        NA
#> 2024-01-04 01:00:00        NA         NA        NA
#> 2024-01-05 01:00:00        NA         NA        NA
#>                 ...                               
#> 2024-12-27 01:00:00  106179.5   99305.69  92431.90
#> 2024-12-28 01:00:00  106051.3   99002.74  91954.18
#> 2024-12-29 01:00:00  106223.8   98814.94  91406.11
#> 2024-12-30 01:00:00  106452.7   98613.30  90773.93
#> 2024-12-31 01:00:00  106283.3   98223.05  90162.77
```
