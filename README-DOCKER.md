# Dobeda CRM - Docker Deployment Guide

This guide will help you deploy Dobeda CRM locally using Docker.

## Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) installed
- [Docker Compose](https://docs.docker.com/compose/install/) (included with Docker Desktop)
- At least 4GB of free RAM
- Ports 8080, 3306, and 8081 available

## Quick Start

### 1. Configure Environment Variables

Copy the example environment file and customize it:

```powershell
Copy-Item .env.example .env
```

Edit `.env` file and set your preferences:
- Database credentials
- Application URL
- Ports

**Important**: Generate a secure 32-character encryption key for `APP_ENC_KEY`

### 2. Create Application Configuration

Before building, you need to create the app configuration file:

```powershell
Copy-Item app\application\config\app-config-sample.php app\application\config\app-config.php
```

Edit `app\application\config\app-config.php` and update:

```php
define('APP_BASE_URL', 'http://localhost:8080/');
define('APP_ENC_KEY', 'your-random-32-character-encryption-key-here');
define('APP_DB_HOSTNAME', 'mysql');
define('APP_DB_USERNAME', 'dobedauser');
define('APP_DB_PASSWORD', 'dobedapass');
define('APP_DB_NAME', 'dobedacrm');
```

### 3. Build and Start Containers

```powershell
# Build the Docker image
docker-compose build

# Start all services
docker-compose up -d
```

### 4. Monitor Startup

Watch the logs to ensure everything starts correctly:

```powershell
docker-compose logs -f app
```

Press `Ctrl+C` to stop following logs.

### 5. Access the Application

Once containers are running:

- **Dobeda CRM**: http://localhost:8080
- **phpMyAdmin**: http://localhost:8081 (Database management)

### 6. First-Time Installation

If the database is empty, navigate to:

```
http://localhost:8080/install
```

Follow the installation wizard:
1. Check system requirements
2. Database setup (should auto-configure)
3. Create admin account
4. Complete installation

## Docker Commands

### View Running Containers
```powershell
docker-compose ps
```

### View Logs
```powershell
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f app
docker-compose logs -f mysql
```

### Stop Containers
```powershell
docker-compose stop
```

### Start Containers
```powershell
docker-compose start
```

### Restart Containers
```powershell
docker-compose restart
```

### Stop and Remove Containers
```powershell
docker-compose down
```

### Stop and Remove Everything (including volumes)
```powershell
docker-compose down -v
```

### Rebuild Application
```powershell
docker-compose build --no-cache app
docker-compose up -d
```

## Accessing the Container

### Execute Commands in Container
```powershell
# Access bash shell
docker-compose exec app bash

# Run Composer commands
docker-compose exec app composer install

# Run npm commands
docker-compose exec app npm install
docker-compose exec app npm run production
```

### Database Access

#### Via phpMyAdmin
- URL: http://localhost:8081
- Server: mysql
- Username: root
- Password: (from .env DB_ROOT_PASSWORD)

#### Via Command Line
```powershell
docker-compose exec mysql mysql -u root -p
```

## File Permissions

If you encounter permission issues:

```powershell
docker-compose exec app chown -R www-data:www-data /var/www/html/uploads
docker-compose exec app chown -R www-data:www-data /var/www/html/application/cache
docker-compose exec app chown -R www-data:www-data /var/www/html/application/logs
docker-compose exec app chown -R www-data:www-data /var/www/html/temp
```

## Persistent Data

Data is stored in Docker volumes:

- `mysql_data` - Database files
- `uploads_data` - Uploaded files
- `temp_data` - Temporary files
- `logs_data` - Application logs

### Backup Database

```powershell
# Create backup
docker-compose exec mysql mysqldump -u root -p dobedacrm > backup.sql

# Restore backup
docker-compose exec -T mysql mysql -u root -p dobedacrm < backup.sql
```

## Troubleshooting

### Container Won't Start

1. Check if ports are already in use:
```powershell
netstat -ano | findstr "8080"
netstat -ano | findstr "3306"
```

2. View detailed error logs:
```powershell
docker-compose logs app
docker-compose logs mysql
```

### Database Connection Issues

1. Ensure MySQL is healthy:
```powershell
docker-compose ps
```

2. Check database credentials in `app-config.php` match `.env`

3. Verify network connectivity:
```powershell
docker-compose exec app ping mysql
```

### Application Errors

1. Check PHP error logs:
```powershell
docker-compose exec app tail -f /var/www/html/application/logs/log-*.php
```

2. Clear cache:
```powershell
docker-compose exec app rm -rf /var/www/html/application/cache/*
```

3. Rebuild assets:
```powershell
docker-compose exec app npm run production
```

### Performance Issues

1. Increase Docker Desktop memory allocation (Settings > Resources)
2. Enable OPcache (already configured in docker/php/php.ini)
3. Use volumes for better performance

## Development Mode

For development with live reload:

1. Modify `docker-compose.yml` to mount source directories
2. Use `npm run watch` instead of `npm run production`
3. Enable PHP display_errors in `docker/php/php.ini`

## Security Notes

**For Production:**
- Change all default passwords
- Use strong encryption keys
- Configure SSL/TLS certificates
- Disable phpMyAdmin or protect with authentication
- Regular security updates
- Configure firewall rules

## Additional Resources

- [Dobeda CRM Documentation](https://help.dobeda.com/)
- [Docker Documentation](https://docs.docker.com/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)

## Support

If you encounter issues:
1. Check the logs
2. Verify all configuration files
3. Ensure Docker Desktop is running
4. Check system requirements
