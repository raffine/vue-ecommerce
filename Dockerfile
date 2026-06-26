# ---- Build stage ----
# Vue 3 + Vite – nowoczesny toolchain, bez flagi --openssl-legacy-provider.
FROM node:22-alpine AS build

WORKDIR /app

# Najpierw same manifesty, by wykorzystać cache warstw Dockera
COPY package.json package-lock.json ./
RUN npm ci

# Reszta źródeł i build produkcyjny -> /app/dist
COPY . .
RUN npm run build

# ---- Serve stage ----
# Obraz unprivileged: nginx działa jako użytkownik nginx (uid 101), nie root,
# i domyślnie nasłuchuje na porcie 8080 (nie wymaga uprawnień do portów < 1024).
FROM nginxinc/nginx-unprivileged:1.27-alpine AS serve

# Konfiguracja serwera ze wsparciem dla routingu SPA (history mode)
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Statyczne pliki z etapu build
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
