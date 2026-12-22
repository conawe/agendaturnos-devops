FROM nginx:alpine

# Configuración explícita del servidor y archivos estáticos de AgendaTurnos.
COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY src/ /usr/share/nginx/html/

EXPOSE 80
