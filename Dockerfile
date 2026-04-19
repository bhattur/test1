FROM alpine:latest

# Install apache
RUN apk add --no-cache apache2

# Create directory for web files
RUN mkdir -p /run/apache2

# Copy index file
COPY index.html /var/www/localhost/htdocs/index.html

# Expose port
EXPOSE 80

# Start apache in foreground
CMD ["/usr/sbin/httpd", "-D", "FOREGROUND"]