# Setup script for Shinylive Dashboard
# This will install the required R packages

# Set CRAN mirror
options(repos = c(CRAN = "https://cloud.r-project.org"))

cat("=================================================\n")
cat("Installing required packages for Shinylive...\n")
cat("=================================================\n\n")

# Required packages
packages <- c("shiny", "ggplot2", "shinylive", "httpuv")

for (pkg in packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    cat("Installing", pkg, "...\n")
    install.packages(pkg)
  } else {
    cat(pkg, "is already installed.\n")
  }
}

cat("\n=================================================\n")
cat("Setup complete!\n")
cat("=================================================\n")
cat("\nNext steps:\n")
cat("1. Run: source('export_shinylive.R')\n")
cat("2. Then: httpuv::runStaticServer('docs/')\n")
cat("=================================================\n")
