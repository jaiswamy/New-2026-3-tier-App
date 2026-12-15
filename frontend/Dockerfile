FROM nginx:alpine

# Remove default Nginx HTML files
RUN rm -rf /usr/share/nginx/html/*

# Copy your app's index.html into the Nginx web root
COPY index.html /usr/share/nginx/html/index.html

# Replace default Nginx config with your reverse-proxy setup
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]