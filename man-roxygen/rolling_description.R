#' @details
#' `<%= tolower(.fun) %>()` is a generic S3 function that preserves
#' the input [class]: [double] vector in, [double] vector out;
#' single-column `xts` in, `xts` out.
#' 
<%
	if (all(c("x","y") %in% names(formals(.fun))))
{ %>
#' @param x,y (([double]), ([double])). A pair of [double] vectors of equal [length], or single-column `xts` objects.
<% } else { %>
#' @param x ([double]). A [double] vector, or a single-column `xts`.
#'
<% } %>
<% fun_args <- names(formals(.fun)) %>
<% if ("timePeriod" %in% fun_args) { %>
#' @param timePeriod ([integer]). Lookback period (window size). A positive [integer]
#'   of [length] 1.
<% } %>
<% if ("na.bridge" %in% fun_args) { %>
#' @param na.bridge ([logical]). A [logical] of [length] 1. [FALSE] by
#'   default. If [TRUE] `NA`-values are ignored. 
#'   See `vignette("missingValues", package = "talib")` for more details.
<% } %>
<% if ("..." %in% fun_args) { %>
#' @param ... Additional parameters.
<% } %>
#'
#' @author <%= .author %>
#'
#' @concept finance
#' @concept technical analysis
#' @concept trading
#' @concept algorithmic trading
#'
<%
	if (all(c("x","y") %in% names(formals(.fun))))
{ %>
#' @examples
#' ## load Bitcoin (BTC)
#' ## series
#' data(BTC, package = "talib")
#'
#' ## calculate the rolling statistic
#' ## between Open and Close
#' output <- talib::<%= .fun %>(x = BTC[[1]], y = BTC[[4]])
#'
#' ## display the results
#' utils::tail(output)
#' 
<% } else { %>
#' @examples
#' ## load Bitcoin (BTC)
#' ## series
#' data(BTC, package = "talib")
#'
#' ## calculate the indicator
#' ## Open
#' output <- talib::<%= .fun %>(x = BTC[[1]])
#' 
#' ## display the results
#' utils::tail(output)
#' 
<% } %>
