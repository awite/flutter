# Flutter Web App

Aplikasi Flutter Web yang dibangun di Docker dengan CI/CD GitHub Actions.

## Struktur

- `myapp/` — Flutter project
- `Dockerfile` — Build Flutter Web
- `.github/workflows/` — CI/CD pipelines
  - `flutter-build.yml` — Build & deploy ke GitHub Pages
  - `docker-build.yml` — Build & push Docker image

## Setup Lokal

```bash
# Build Docker image
docker build -t flutter-web-builder .

# Jalankan container & extract output
docker run --rm -v $(pwd)/build-output:/output flutter-web-builder cp -r /app/build/web /output/

# Serve di localhost:8080
docker compose -f docker-compose.serve.yml up
```

## GitHub Setup

1. **Buat repository** di https://github.com/new
2. **Enable GitHub Pages**:
   - Settings → Pages → Build and deployment
   - Source: Deploy from a branch
   - Branch: `gh-pages`
3. **Push code**:
   ```bash
   git add .
   git commit -m "Initial Flutter Web setup"
   git remote add origin https://github.com/USERNAME/REPO.git
   git branch -M main
   git push -u origin main
   ```

4. **Actions berjalan otomatis**:
   - Setiap push ke `main` → auto-build
   - Artifacts tersimpan di GitHub
   - Web auto-deploy ke GitHub Pages di `https://USERNAME.github.io/REPO`

## Docker Registry

Untuk push image ke GitHub Container Registry:
1. Personal Access Token (Settings → Developer settings → Tokens)
2. Actions akan auto-push ke `ghcr.io/USERNAME/REPO:main`

## Environment Variables

`.env` (tidak di-commit):
```
FLUTTER_ROOT=/path/to/flutter
DART_CHANNEL=stable
```
