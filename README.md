# vue-ecommerce

A Vue 3 + Vite single-page e-commerce demo (ant-design-vue 4, Vuex, Vue Router),
fetching product data from [dummyjson.com](https://dummyjson.com).

## Local development

### Project setup
```
npm install
```

### Start dev server (hot reload) — http://localhost:8080
```
npm run dev
```

### Build for production (output -> dist/)
```
npm run build
```

### Preview the production build locally — http://localhost:8080
```
npm run preview
```

### Run end-to-end tests (Playwright)
```
npm run test:e2e
```

## Running with Docker

The app is served as a static SPA by a hardened, **non-root** nginx
(`nginx-unprivileged`) listening on port **8080** inside the container.
The build is multi-stage, so the final image contains only nginx + the
compiled static files (no Node, no source, no `node_modules`).

**Prerequisites:** Docker + Docker Compose.

### Recommended: Docker Compose
```
docker compose up -d --build
```
The app is then available at http://localhost:8080

Stop and remove the container:
```
docker compose down
```

The Compose file applies several hardening measures: read-only root filesystem
(with `tmpfs` for nginx temp dirs), `cap_drop: ALL`, `no-new-privileges`, and
memory/CPU limits.

### Alternative: plain Docker
```
docker build -t vue-ecommerce:latest .
docker run --rm -p 8080:8080 vue-ecommerce:latest
```

> **Note on TLS:** the container serves plain HTTP on 8080. Terminate TLS at a
> reverse proxy / load balancer (or a platform such as Firebase Hosting) in front
> of it; do not expose the container directly to the internet without HTTPS.

## Deploy (Firebase Hosting)
```
npm run deploy
```
