# GitHub Pages Deploy Package

This folder is intended as the GitHub Pages deployment package for the static part of the site.

## What to include

The static files required for GitHub Pages are:
- `index.html`
- `style.css`
- `auth.js`
- `active-records.html`
- `booking.html`
- `card-example.html`
- `monobank-confirm.html`
- `payment.html`
- `payment-success.html`
- `olgamaster.png`
- `MarinaMaster.png`
- `gallery-1.jpg`
- `gallery-2.jpg`
- `gallery-3.webp`
- `gallery-4.jpg`
- `gallery-5.jpg`

## Important note

GitHub Pages only serves static files. The current project also includes server-side/backend pages (`server.js`, `db.js`, `database.json`) and client-side requests to `http://localhost:3001`. Those backend-dependent features will not work on GitHub Pages unless you host a backend separately.

If you only want the static website, use the files above.

## How to build the deploy package locally

From the project root (`c:\Users\Admin\Desktop\saittt`), run:

```powershell
cd c:\Users\Admin\Desktop\saittt\deploy
powershell -NoProfile -ExecutionPolicy Bypass -File .\copy-files.ps1
```

This script copies the required files from the repository root into this `deploy` folder.

## GitHub Pages notes

- Set the repository branch to `main`
- Set Pages source to `main` branch and `/ (root)` if using root HTML
- Or upload the contents of this `deploy` folder to your GitHub repository
- The site will be served as a static site

## If you want to upload manually

1. Open GitHub repository.
2. Go to `Add file` > `Upload files`.
3. Upload the files listed above.
4. Commit to the `main` branch.
5. Enable Pages in repository settings.

## If you need full deploy automation

Use `copy-files.ps1` in this folder to refresh the deploy package before upload.
