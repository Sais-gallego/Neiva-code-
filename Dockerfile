# Imagen base ligera de Nginx sobre Alpine Linux
FROM nginx:alpine

# Copiar configuración personalizada de Nginx
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copiar todos los archivos estáticos de NeivaCore a la raíz del servidor web
COPY . /usr/share/nginx/html

# Exponer el puerto estándar HTTP
EXPOSE 80

# Comando de arranque del servidor Nginx
CMD ["nginx", "-g", "daemon off;"]
