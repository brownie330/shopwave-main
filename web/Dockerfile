FROM nginx:1.27-alpine
ENV API_HOST=api API_PORT=8080
COPY index.html /usr/share/nginx/html/index.html
COPY nginx.conf /etc/nginx/templates/default.conf.template   # nginx substitutes ${API_HOST} at start
EXPOSE 80
