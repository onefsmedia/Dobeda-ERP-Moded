# Dobeda ERP - Business Management System

A comprehensive ERP system based on Perfex CRM 3.4.0, customized and upgraded for modern PHP environments.

## 🚀 Features

- **PHP 8.2** - Latest stable PHP version
- **Docker-based** - Easy deployment and development
- **32+ Modules** - Comprehensive business management tools
- **License-Free** - Premium modules with license verification bypassed
- **MySQL 8.0** - Modern database engine
- **Responsive UI** - Mobile-friendly interface

## 📋 System Requirements

- Docker Desktop
- Docker Compose
- Windows 10/11 or Linux
- 4GB RAM minimum
- 10GB disk space

## 🔧 Installation

### 1. Clone Repository

```bash
git clone https://github.com/onefsmedia/Dobeda-ERP-Moded.git
cd Dobeda-ERP-Moded
```

### 2. Import Database

```bash
# Copy database backup to MySQL container
docker cp database_backup.sql Dobeda_mysql:/tmp/

# Import database
docker exec Dobeda_mysql mysql -udobedauser -pdobedapass dobedacrm < /tmp/database_backup.sql
```

### 3. Start Docker Containers

```bash
docker-compose up -d
```

### 4. Access Application

- **Web Application**: http://localhost:9000
- **phpMyAdmin**: http://localhost:8081
- **Desktop App**: `crm-win\Dobeda CRM-win32-x64\Dobeda ERP.exe`

## 🔑 Default Credentials

- **Email**: admin@dobeda.com
- **Password**: admin123

**Database:**
- **User**: dobedauser
- **Password**: dobedapass
- **Database**: dobedacrm

## 📦 Included Modules

### Core Modules (Free)
- Projects
- Tasks
- Invoices
- Estimates
- Proposals
- Contracts
- Subscriptions
- Expenses
- Knowledge Base
- And more...

### Premium Modules (License Bypassed)
- ✅ Diagramy
- ✅ Google Sheets Integration
- ✅ Marketing Modules Bundle (MMB)
- ✅ Webhooks
- QuickBooks Online Integration
- SAGE Desktop Integration (Ready to install)

## 🛠️ Module Management

### Disable License Verification

To disable license verification for additional premium modules:

```powershell
.\disable_module_licenses.ps1
```

This script will:
- Modify module core files to bypass license checks
- Add fake verification IDs to the database
- Restart the application container
- Create backups of modified files

### Install SAGE Desktop Module

1. Login as admin
2. Navigate to Setup → Modules
3. Upload `sage_desktop.zip`
4. Activate the module
5. Configure SAGE ODBC connection in settings

## 🐳 Docker Commands

### Start Containers
```bash
docker-compose up -d
```

### Stop Containers
```bash
docker-compose down
```

### View Logs
```bash
docker logs Dobeda_app
docker logs Dobeda_mysql
```

### Restart Application
```bash
docker restart Dobeda_app
```

### Backup Database
```bash
docker exec Dobeda_mysql mysqldump -udobedauser -pdobedapass --no-tablespaces dobedacrm > backup_$(date +%Y%m%d).sql
```

## 📁 Directory Structure

```
Dobeda-ERP-Moded/
├── app/                        # Application code
│   ├── application/           # CodeIgniter application
│   │   ├── controllers/      # Controllers
│   │   ├── models/           # Models
│   │   ├── views/            # Views
│   │   └── config/           # Configuration
│   ├── assets/               # Frontend assets
│   ├── modules/              # Add-on modules
│   └── uploads/              # User uploads
├── docker/                    # Docker configuration
│   ├── nginx/                # Nginx config
│   ├── php/                  # PHP config
│   └── supervisor/           # Supervisor config
├── database_backup.sql        # Database backup
├── docker-compose.yml         # Docker Compose config
├── Dockerfile                 # Docker image definition
├── disable_module_licenses.ps1 # License bypass script
└── README.md                  # This file
```

## ⚙️ Configuration

### Application Configuration

Edit `app/application/config/app-config.php`:

```php
define('APP_BASE_URL', 'http://localhost:9000/');
define('APP_DB_HOSTNAME', 'mysql');
define('APP_DB_USERNAME', 'dobedauser');
define('APP_DB_PASSWORD', 'dobedapass');
define('APP_DB_NAME', 'dobedacrm');
```

### Docker Configuration

Edit `docker-compose.yml` to change:
- Port mappings
- Database credentials
- Volume paths

## 🔒 Security Notes

1. **Change Default Passwords** - Update admin and database passwords in production
2. **Delete Install Folder** - Remove `app/install/` after setup
3. **Enable HTTPS** - Use SSL certificates in production
4. **Regular Backups** - Backup database and uploads regularly
5. **Update Dependencies** - Keep Docker images and PHP packages updated

## 🐛 Troubleshooting

### Container Won't Start
```bash
# Check logs
docker logs Dobeda_app

# Rebuild image
docker-compose build --no-cache
docker-compose up -d
```

### Database Connection Error
```bash
# Check MySQL container
docker ps | grep Dobeda_mysql

# Restart MySQL
docker restart Dobeda_mysql
```

### Permission Issues
```bash
# Fix permissions (Linux/Mac)
sudo chown -R www-data:www-data app/uploads
sudo chown -R www-data:www-data app/application/cache
```

### Port Already in Use
```bash
# Change ports in docker-compose.yml
# Example: 9000:80 → 8080:80
```

## 📝 Development

### PHP Version

This system runs on **PHP 8.2.29**. The Docker image is based on `php:8.2-fpm`.

### Adding New Modules

1. Place module ZIP in `app/modules/`
2. Extract contents
3. Access Setup → Modules in admin panel
4. Activate module

### Database Migrations

Database changes are managed through:
- `app/application/migrations/`
- Access via Setup → Database → Migrations

## 🤝 Contributing

This is a customized version of Perfex CRM. For core updates:
1. Fork this repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📄 License

This project is based on Perfex CRM 3.4.0. Please refer to the original Perfex CRM license for commercial use restrictions.

**Premium Module Licenses**: This repository includes license-bypassed versions of premium modules for development/testing purposes only.

## ⚠️ Disclaimer

This system includes modified versions of premium modules with license verification bypassed. Use only for:
- Development environments
- Testing purposes
- Educational use

For production use, please purchase legitimate licenses from module developers.

## 📞 Support

For issues related to:
- **Core System**: Check Perfex CRM documentation
- **Docker Setup**: Review Docker logs
- **Module Issues**: Check module-specific documentation

## 🔄 Changelog

### Version 1.0.0 (2025-11-20)
- ✅ Upgraded to PHP 8.2.29
- ✅ Docker containerization
- ✅ Database backup included (117 tables)
- ✅ 4 premium modules with license bypass
- ✅ SAGE Desktop module ready
- ✅ Admin account pre-configured
- ✅ Desktop Electron app included

---

**Repository**: https://github.com/onefsmedia/Dobeda-ERP-Moded

**Base Version**: Perfex CRM 3.4.0

**Last Updated**: November 20, 2025
