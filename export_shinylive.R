# Set CRAN mirror
options(repos = c(CRAN = "https://cloud.r-project.org"))

# Check if shinylive is installed
if (!requireNamespace("shinylive", quietly = TRUE)) {
  stop("Please install shinylive first using: install.packages('shinylive')")
}

library(shinylive)

# Export the Shiny app to Shinylive format
cat("Exporting Shiny app to Shinylive format...\n")
shinylive::export(".", "site")

cat("\n=================================================\n")
cat("Shinylive app exported successfully!\n")
cat("=================================================\n")
cat("\nTo view your app, run:\n")
cat("  httpuv::runStaticServer('site/')\n")
cat("\nThen open your browser to the URL shown.\n")
cat("=================================================\n")
