# nginx web server
FROM nginx:alpine

# Hapus config default nginx
RUN rm -rf /usr/share/nginx/html/*

# Copy semua file project ke folder nginx
COPY . /usr/share/nginx/html

# Expose port 80
EXPOSE 80

# Jalankan nginx
CMD ["nginx", "-g", "daemon off;"]
