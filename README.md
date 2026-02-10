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

# Step 3: Run the app locally
httpuv::runStaticServer("docs/")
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

This will create a `docs/` directory with your Shinylive app.

#### Step 3: Run the App Locally

```r
httpuv::runStaticServer("docs/")
```

Then open your browser to the URL shown (typically http://127.0.0.1:8080).

## Deployment

### GitHub Pages (Recommended)

The `docs/` directory is configured for easy GitHub Pages deployment:

1. **Initialize Git** (if not already):
   ```bash
   git init
   git add .
   git commit -m "Initial commit with Shinylive dashboard"
   ```

2. **Create GitHub repo and push**:
   ```bash
   git remote add origin https://github.com/YOUR_USERNAME/shiny_live.git
   git branch -M main
   git push -u origin main
   ```

3. **Configure GitHub Pages**:
   - Go to your repo on GitHub
   - Click **Settings** > **Pages**
   - Under **Source**, select **Deploy from a branch**
   - Under **Branch**, select **main** and folder **/docs**
   - Click **Save**

4. **Wait 2-3 minutes**, then visit:
   `https://YOUR_USERNAME.github.io/shiny_live/`

### Other Hosting Options

The `docs/` directory can also be deployed to:
- Netlify (drag and drop the `docs/` folder)
- Vercel
- AWS S3 + CloudFront
- Azure Static Web Apps
- Any static web server

## How It Works

Shinylive uses WebAssembly (via webR) to run R and Shiny entirely in the browser. No R server is needed - everything runs client-side!

## Files

- `app.R` - The Shiny application code
- `setup.R` - Package installation helper
- `export_shinylive.R` - Script to export the app to Shinylive format
- `docs/` - The exported Shinylive app (created after running export, ready for GitHub Pages)
