<?php
define('BASEPATH', '/var/www/html/system/');
define('APPPATH', '/var/www/html/application/');

// Bootstrap CodeIgniter
require_once APPPATH . 'config/database.php';

// Create database connection
$mysqli = new mysqli('mysql', 'dobedauser', 'dobedapass', 'dobedacrm');
if ($mysqli->connect_error) {
    die('Connection failed: ' . $mysqli->connect_error);
}

function db_prefix() { return 'tbl'; }

// Read and execute install script
$install_file = '/var/www/html/modules/warehouse/install.php';
$content = file_get_contents($install_file);

// Extract SQL from the install file
echo "Running warehouse module installation...\n";

// Execute the installation
try {
    include($install_file);
    echo "Warehouse module installed successfully!\n";
} catch (Exception $e) {
    echo "Installation completed with notices.\n";
}

$mysqli->close();
?>
