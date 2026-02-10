# MTCars Shinylive Dashboard

A serverless Shiny dashboard that runs entirely in the browser using Shinylive.

## Features

- **Interactive scatter plot**: Explore relationships between different variables
- **MPG histogram**: Visualize the distribution of fuel efficiency
- **Summary statistics**: View key metrics for MPG, HP, and Weight
- **Dynamic filtering**: Filter cars by number of cylinders

## Quick Start

### Option 1: Automated Setup

From the `shiny_live` directory in R:

```r
# Step 1: Install packages
source("setup.R")

# Step 2: Export to Shinylive
source("export_shinylive.R")

# Step 3: Run the app
httpuv::runStaticServer("site/")
```

### Option 2: Manual Setup

#### Step 1: Install Required Packages

```r
install.packages(c("shiny", "ggplot2", "shinylive", "httpuv"))
```

Note: If you encounter issues installing `shinylive` on macOS, you may need to install `libarchive` first:

```bash
brew install libarchive
```

#### Step 2: Export to Shinylive Format

From the `shiny_live` directory, run:

```r
source("export_shinylive.R")
```

This will create a `site/` directory with your Shinylive app.

#### Step 3: Run the App Locally

```r
httpuv::runStaticServer("site/")
```

Then open your browser to the URL shown (typically http://127.0.0.1:8080).

## Deployment

The `site/` directory can be deployed to any static web hosting service:

- GitHub Pages
- Netlify
- Vercel
- AWS S3
- Azure Static Web Apps
- Any web server

Simply upload the contents of the `site/` directory to your hosting service.

## How It Works

Shinylive uses WebAssembly (via webR) to run R and Shiny entirely in the browser. No R server is needed - everything runs client-side!

## Files

- `app.R` - The Shiny application code
- `export_shinylive.R` - Script to export the app to Shinylive format
- `site/` - The exported Shinylive app (created after running export)
