## script: Run sanitizers via R-Hub
## description:
##	This script will trigger the rhub-workflow for
##  m1-san, asan, and ubsan.
##  At the last run m1-san took 45 mins, so its an expensive
##  run which should only be run before CRAN release to avoid hogging
##  r-hub ressources.
if (!requireNamespace("rhub", quietly = TRUE)) {
	stop(
		"Package {rhub} is not installed. Install it with install.packages(\'rhub\').",
		call. = FALSE
	)
}

rhub::rhub_check(
	platforms = grep(
		pattern = 'san',
		x = rhub::rhub_platforms()[['name']],
		value = TRUE
	)
)
