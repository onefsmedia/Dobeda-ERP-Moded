# Perfex CRM Dockerfile - Simplified for local development
FROM php:8.2-fpm

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    curl \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    libzip-dev \
    libicu-dev \
    zip \
    unzip \
    nginx \
    supervisor \
    libfreetype6-dev \
    libjpeg62-turbo-dev \
    libwebp-dev \
    libxpm-dev \
    && rm -rf /var/lib/apt/lists/*

# Install PHP extensions
RUN docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp \
    && docker-php-ext-install -j$(nproc) \
    pdo_mysql \
    mysqli \
    mbstring \
    exif \
    pcntl \
    bcmath \
    gd \
    zip \
    intl \
    opcache

# Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Install Node.js and npm
RUN curl -fsSL https://deb.nodesource.com/setup_18.x | bash - \
    && apt-get install -y nodejs \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /var/www/html

# Copy configuration files
COPY docker/nginx/default.conf /etc/nginx/sites-available/default
COPY docker/php/php.ini /usr/local/etc/php/conf.d/custom.ini
COPY docker/supervisor/supervisord.conf /etc/supervisor/conf.d/supervisord.conf

# Create startup script
RUN echo '#!/bin/bash\n\
set -e\n\
echo "Setting permissions..."\n\
chown -R www-data:www-data /var/www/html/uploads /var/www/html/application/cache /var/www/html/application/logs /var/www/html/temp || true\n\
chmod -R 775 /var/www/html/uploads /var/www/html/application/cache /var/www/html/application/logs /var/www/html/temp || true\n\
\n\
if [ ! -d "/var/www/html/application/vendor" ]; then\n\
  echo "Installing Composer dependencies..."\n\
  cd /var/www/html/application && composer install --no-dev --optimize-autoloader --ignore-platform-req=ext-imap\n\
fi\n\
\n\
if [ ! -d "/var/www/html/node_modules" ]; then\n\
  echo "Installing npm dependencies..."\n\
  cd /var/www/html && npm install --legacy-peer-deps\n\
fi\n\
\n\
echo "Starting services..."\n\
exec /usr/bin/supervisord -c /etc/supervisor/conf.d/supervisord.conf\n\
' > /usr/local/bin/start.sh && chmod +x /usr/local/bin/start.sh

# Expose port 80
EXPOSE 80

# Start with the startup script
CMD ["/usr/local/bin/start.sh"]
