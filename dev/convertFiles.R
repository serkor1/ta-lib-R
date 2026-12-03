files <- list.files(
	path = "dev/temp",
	pattern = "*.csv",
	full.names = TRUE
)

for (file in files) {
	x <- data.table::fread(
		file
	)

	saveRDS(
		x,
		paste0(
			"tests/parity/",
			gsub(".csv", replacement = ".rda", basename(file))
		),
		compress = "xz"
	)
}
