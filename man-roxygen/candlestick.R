#' @note
#'
#' The candlestick patterns recognition comes with a wide variety of options.
#' See `vignette("candlestickPatterns", package = "talib")` for more details.
#'
#' @returns
#'
#' An (n \ifelse{html}{\out{&times;}}{x} `r NCOL(<%= tolower(.fun) %>(talib::BTC<%= if (.fun == "variable_moving_average_period") ", periods = runif(nrow(talib::BTC), 10, 20)" else "" %>))`)-object of same [class] of x:
#'
#' `r BTC <- talib::BTC; generate_returns_section(<%= tolower(.fun) %>(BTC<%= if (.fun == "variable_moving_average_period") ", periods = runif(nrow(BTC), 10, 20)" else "" %>))`
#'
#' If `options(talib.normalize = FALSE)` the values will be [integer].
