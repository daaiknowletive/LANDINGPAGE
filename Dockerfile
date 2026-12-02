FROM nginx:alpine

# Remove default Nginx configuration and demo files
RUN rm -rf /etc/nginx/conf.d/default.conf /usr/share/nginx/html/*

# Copy our custom multi-subdomain configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy all landing page folders, root index, and assets
COPY . /usr/share/nginx/html/

# Keep deployment/config files out of the web root
RUN rm -f /usr/share/nginx/html/nginx.conf /usr/share/nginx/html/Dockerfile /usr/share/nginx/html/.dockerignore

# Expose HTTP port 80
EXPOSE 80

# Start Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]
