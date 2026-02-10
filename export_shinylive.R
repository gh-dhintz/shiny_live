# Set CRAN mirror
options(repos = c(CRAN = "https://cloud.r-project.org"))

# Check if shinylive is installed
if (!requireNamespace("shinylive", quietly = TRUE)) {
  stop("Please install shinylive first using: install.packages('shinylive')")
}

library(shinylive)

# Export the Shiny app to Shinylive format
cat("Exporting Shiny app to Shinylive format...\n")
shinylive::export(".", "docs")

cat("\n=================================================\n")
cat("Shinylive app exported successfully!\n")
cat("=================================================\n")
cat("\nTo view your app locally, run:\n")
cat("  httpuv::runStaticServer('docs/')\n")
cat("\nTo deploy to GitHub Pages:\n")
cat("  1. Push the 'docs/' folder to your GitHub repo\n")
cat("  2. Go to repo Settings > Pages\n")
cat("  3. Set Source to 'Deploy from a branch'\n")
cat("  4. Set Branch to 'main' and folder to '/docs'\n")
cat("  5. Save and wait a few minutes\n")
cat("\nThen open your browser to the URL shown.\n")
cat("=================================================\n")
