# Πρώτο σταδιο Build της React/Vite εφαρμογής 
FROM node:20-alpine AS builder

WORKDIR /app

# Αντιγραφή package.json και εγκατάσταση dependencies
COPY package*.json ./
RUN npm ci

# Αντιγραφή code και build της εφαρμογής
COPY . .
RUN npm run build

# --- Στάδιο 2: Σερβίρισμα με Nginx ---
FROM nginx:alpine

# Αντιγραφή του custom nginx config επειδή διαθέτουμε react router
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Αντιγραφή των built αρχείων από το αρχικό στάδιο 1
COPY --from=builder /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]