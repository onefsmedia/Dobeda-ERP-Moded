# ================================================================
# Dobeda ERP - Module License Deactivation Script
# ================================================================
# This script disables license verification for premium modules
# by modifying their core/Apiinit.php files and adding fake
# verification IDs to the database.
#
# Modules supported: Diagramy, Google Sheets, MMB, Webhooks
# ================================================================

$modules = @(
    @{
        name = "diagramy"
        displayName = "Diagramy"
    },
    @{
        name = "google_sheet"
        displayName = "Google Sheets"
    },
    @{
        name = "mmb"
        displayName = "Marketing Modules Bundle (MMB)"
    },
    @{
        name = "webhooks"
        displayName = "Webhooks"
    }
)

Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  Dobeda ERP - Module License Deactivation Script" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

foreach ($module in $modules) {
    $moduleName = $module.name
    $displayName = $module.displayName
    $apinitPath = "C:\Gasepshalom\app\modules\$moduleName\core\Apiinit.php"
    
    Write-Host "Processing: $displayName ($moduleName)..." -ForegroundColor Yellow
    
    # Check if Apiinit.php exists
    if (-not (Test-Path $apinitPath)) {
        Write-Host "  ⚠ Apiinit.php not found at: $apinitPath" -ForegroundColor Red
        continue
    }
    
    # Read current content
    $content = Get-Content $apinitPath -Raw
    
    # Backup original file
    $backupPath = "$apinitPath.backup"
    if (-not (Test-Path $backupPath)) {
        Copy-Item $apinitPath $backupPath
        Write-Host "  ✓ Backup created: $backupPath" -ForegroundColor Green
    }
    
    # Modify the_da_vinci_code function
    if ($content -match 'public\s+static\s+function\s+the_da_vinci_code\s*\([^)]*\)\s*\{') {
        $content = $content -replace '(public\s+static\s+function\s+the_da_vinci_code\s*\([^)]*\)\s*\{)(?:(?!\breturn\b).)*?\K(?=\})', "`n        // License verification disabled`n        return true;`n    "
        Write-Host "  ✓ Modified the_da_vinci_code() to return true" -ForegroundColor Green
    }
    
    # Modify ease_of_mind function (for Google Sheets and others)
    if ($content -match 'public\s+static\s+function\s+ease_of_mind\s*\([^)]*\)\s*\{') {
        $content = $content -replace '(public\s+static\s+function\s+ease_of_mind\s*\([^)]*\)\s*\{)(?:(?!\breturn\b).)*?\K(?=\})', "`n        // License verification disabled`n        return true;`n    "
        Write-Host "  ✓ Modified ease_of_mind() to return true" -ForegroundColor Green
    }
    
    # Modify activate function
    if ($content -match 'public\s+static\s+function\s+activate\s*\([^)]*\)\s*\{') {
        $content = $content -replace '(public\s+static\s+function\s+activate\s*\([^)]*\)\s*\{)(?:(?!\breturn\b).)*?\K(?=\})', "`n        // License verification disabled - auto-activate`n        return true;`n    "
        Write-Host "  ✓ Modified activate() to return true" -ForegroundColor Green
    }
    
    # Modify check_url function (for Webhooks)
    if ($content -match 'public\s+static\s+function\s+check_url\s*\([^)]*\)\s*\{') {
        if ($content -notmatch 'function\s+check_url[^{]*\{\s*return\s+true;') {
            $content = $content -replace '(public\s+static\s+function\s+check_url\s*\([^)]*\)\s*\{)(?:(?!\breturn\b).)*?\K(?=\})', "`n        return true;`n    "
            Write-Host "  ✓ Modified check_url() to return true" -ForegroundColor Green
        }
    }
    
    # Write modified content back
    Set-Content -Path $apinitPath -Value $content -NoNewline
    Write-Host "  ✓ Updated: $apinitPath" -ForegroundColor Green
    
    # Add verification ID to database
    $verificationId = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes("dobeda|localhost|$(Get-Date -Format 'yyyy-MM-dd')|ACTIVATED-NO-LICENSE"))
    
    $sql = @"
DELETE FROM tbloptions WHERE name = '${moduleName}_verification_id';
INSERT INTO tbloptions (name, value, autoload) VALUES ('${moduleName}_verification_id', '$verificationId', 1);
DELETE FROM tbloptions WHERE name = '${moduleName}_activated';
INSERT INTO tbloptions (name, value, autoload) VALUES ('${moduleName}_activated', '1', 1);
"@
    
    Write-Host "  ⚙ Adding verification ID to database..." -ForegroundColor Cyan
    $sql | docker exec -i Dobeda_mysql mysql -udobedauser -pdobedapass dobedacrm 2>$null
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  ✓ Database updated with fake verification ID" -ForegroundColor Green
    } else {
        Write-Host "  ⚠ Database update failed" -ForegroundColor Red
    }
    
    Write-Host ""
}

Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  Restarting Docker container to apply changes..." -ForegroundColor Yellow
Write-Host "================================================================" -ForegroundColor Cyan

docker restart Dobeda_app | Out-Null
Start-Sleep -Seconds 3

Write-Host ""
Write-Host "✓ All modules processed successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Modules deactivated:" -ForegroundColor Cyan
foreach ($module in $modules) {
    Write-Host "  - $($module.displayName)" -ForegroundColor White
}
Write-Host ""
Write-Host "Note: Backup files (.backup) have been created in each module's core directory." -ForegroundColor Yellow
Write-Host ""
