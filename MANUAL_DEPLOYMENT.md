# Manual GitHub Deployment Guide

Since you're logged into GitHub, here's the easiest way to deploy your NovaTech website:

## Step 1: Create GitHub Repository

1. Go to [github.com](https://github.com)
2. Click the "+" icon in the top right corner
3. Select "New repository"
4. Repository name: `NovaTech`
5. Description: "NovaTech business website"
6. Make sure it's set to "Public"
7. Check "Add a README file"
8. Click "Create repository"

## Step 2: Upload Your Website Files

For each file, follow these steps:

### Upload index.html
1. In your GitHub repository, click "Add file" → "Upload files"
2. Drag and drop `index.html` from your computer
3. Click "Commit changes" at the bottom

### Upload about.html
1. Click "Add file" → "Upload files" again
2. Drag and drop `about.html`
3. Click "Commit changes"

### Upload style.css
1. Click "Add file" → "Upload files"
2. Drag and drop `style.css`
3. Click "Commit changes"

## Step 3: Enable GitHub Pages

1. Go to your repository settings (click "Settings" tab)
2. In the left sidebar, click "Pages"
3. Under "Source", select "Deploy from a branch"
4. Choose "main" branch and "/ (root)" folder
5. Click "Save"

## Step 4: Your Website is Live!

Your website will be available at:
```
https://yourusername.github.io/NovaTech
```

## Step 5: View on Mobile

1. Copy your GitHub Pages URL
2. Open it in any phone browser
3. Your website will automatically adapt to the phone screen
4. Share this URL with anyone to view your website on their phone!

## Quick Commands (if you prefer command line)

If you want to use command line instead:

```bash
# Add remote origin (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/NovaTech.git

# Push to GitHub
git branch -M main
git push -u origin main
```

Then follow Step 3 above to enable GitHub Pages.

## Need Help?

- Check the `README.md` file for more detailed instructions
- Visit [GitHub Pages documentation](https://docs.github.com/en/pages)
- Your website files are ready - just need to upload them to GitHub!