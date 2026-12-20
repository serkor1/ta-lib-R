<% if (any(grepl(pattern = "formula", x = names(formals(.fun))))) { %>
<% n_vars <- length(all.vars(as.formula(.formula))) %>
#' @details
#' `<%= tolower(.fun) %>` is a generic S3 function that preserves the [class] of `x` for exported methods.
#' Otherwise it defaults to objects that are coercible to [data.frame], and will return a [matrix].
#' 
<% if (n_vars == 1) { %>
#' @param x A univariate OHLC-V series coercible to [data.frame] or a [double]-[vector].
<% } %>
<% if (n_vars > 1) { %>
#' @param x A OHLC-V series coercible to [data.frame].
<% } %>
#'
#' @param formula ([formula]). An optional `<%= length(all.vars(as.formula(.formula))) %>`-variable [formula] selecting columns from `x` via [model.frame]. Defaults to `<%= deparse(as.formula(.formula)) %>`. 
#'
<% } %>
#'
<% fun_args <- names(formals(.fun)) %>
<% if ("timePeriod" %in% fun_args) { %>
#' @param timePeriod ([integer]). Lookback period. A positive [integer] of [length] 1.
<% } %>
<% if ("penetration" %in% fun_args) { %>
#' @param penetration ([double]). Penetration threshold for candlestick pattern
#'   recognition, expressed as a fraction of the candle body. A [double] of
#'   [length] 1.
<% } %>
<% if ("na.bridge" %in% fun_args) { %>
#' @param na.bridge ([logical]). A [logical] of [length] 1. [FALSE] by
#'   default. If [TRUE] `NA`-values are ignored. 
#'   See `vignette("missingValues", package = "talib")` for more details.
<% } %>
<% if ("..." %in% fun_args) { %>
#' @param ... Additional parameters passed into [model.frame].
<% } %>
#'
#' @author <%= .author %>
#'
#' @concept finance
#' @concept technical analysis
#' @concept trading
#' @concept algorithmic trading
#'
<% if (!exists(".custom_example")) { %>
#' @examples
#' ## load Bitcoin (BTC) series
#' data(BTC, package = "talib")
#'
#' ## calculate the indicator
#' output <- talib::<%= .fun %>(BTC)
#'
#' ## display the results
#' utils::tail(output)
<% } %>
