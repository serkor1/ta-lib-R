## script: zzz
## date: 2025-08-13
## author: Serkan Korkmaz, serkor1@duck.com
## objective:
## script start;

## package hooks
##
## .onLoad initializes TA-Lib when the namespace is loaded (including via
## `::` without attach). .onAttach only emits the startup banner; the C
## initializer lives in .onLoad to avoid running TA_Initialize twice on
## library(talib).
##
## Symmetrically, teardown lives in .onUnload only. A bare detach()
## leaves the namespace loaded, so resetting candle settings / shutting
## down TA-Lib there would strand a half-initialized library; .onUnload
## fires exactly when the namespace is truly gone.
.onAttach <- function(
	libname,
	pkgname,
	...
) {
	## startup message when
	## library(talib)
	packageStartupMessage(
		paste0(
			"Loading {",
			utils::packageName(),
			"} v",
			utils::packageVersion(pkgname)
		)
	)
}

.onLoad <- function(
	libname,
	pkgname,
	...
) {
	## initialize TA-Lib
	## on load
	.Call(C_initialize_ta_lib)
}

.onUnload <- function(
	libpath,
	...
) {
	## reset candles on
	## unload
	.Call(C_reset_candle_setting)

	## shutdown TA-Lib
	## on unload
	.Call(C_shutdown_ta_lib)
}

## script end;
