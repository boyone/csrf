# Stage 1: Build the application
FROM composer:lts AS build

# Set working directory
WORKDIR /app
COPY . /app
# Install system dependencies and PHP extensions
RUN composer install --optimize-autoloader
RUN php artisan migrate:fresh --seed


FROM php:8.4.5-fpm-bookworm

WORKDIR /app
# Copy application from the build stage
COPY --from=build /app /app

# Set permissions for Laravel

# Expose port 8000
EXPOSE 8000

# Start Nginx and PHP-FPM
CMD ["php", "artisan", "serve", "--host=0.0.0.0"]
