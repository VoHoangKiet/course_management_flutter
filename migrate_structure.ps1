# PowerShell script để di chuyển cấu trúc thư mục Flutter
# Chạy script này để tổ chức lại codebase theo feature-based architecture

Write-Host "🚀 Bắt đầu di chuyển cấu trúc thư mục..." -ForegroundColor Green

# 1. Di chuyển API client
Write-Host "📁 Di chuyển API client..." -ForegroundColor Yellow
if (Test-Path "lib\common\api") {
    if (!(Test-Path "lib\shared\common")) { New-Item -ItemType Directory -Path "lib\shared\common" -Force }
    if (!(Test-Path "lib\shared\common\api")) { New-Item -ItemType Directory -Path "lib\shared\common\api" -Force }
    Move-Item "lib\common\api\*" "lib\shared\common\api\" -Force
    Write-Host "✅ API client đã được di chuyển" -ForegroundColor Green
}

# 2. Di chuyển constants
Write-Host "📁 Di chuyển constants..." -ForegroundColor Yellow
if (Test-Path "lib\common\const") {
    Move-Item "lib\common\const\*" "lib\core\constants\" -Force
    Write-Host "✅ Constants đã được di chuyển" -ForegroundColor Green
}

# 3. Di chuyển User-related files
Write-Host "👥 Di chuyển User files..." -ForegroundColor Yellow

# User blocs
if (Test-Path "lib\blocs\user") {
    Move-Item "lib\blocs\user\*" "lib\features\users\presentation\blocs\" -Force
    Write-Host "✅ User blocs đã được di chuyển" -ForegroundColor Green
}

# User repositories
if (Test-Path "lib\repositories\user_repository.dart") {
    Move-Item "lib\repositories\user_repository.dart" "lib\features\users\data\repositories\" -Force
    Write-Host "✅ User repository đã được di chuyển" -ForegroundColor Green
}

# User services
if (Test-Path "lib\services\user_service.dart") {
    Move-Item "lib\services\user_service.dart" "lib\features\users\data\services\" -Force
    Write-Host "✅ User service đã được di chuyển" -ForegroundColor Green
}

# User DTOs
if (Test-Path "lib\dtos\user") {
    Move-Item "lib\dtos\user\*" "lib\features\users\data\models\" -Force
    Write-Host "✅ User DTOs đã được di chuyển" -ForegroundColor Green
}

# User widgets
if (Test-Path "lib\widgets\user") {
    Move-Item "lib\widgets\user\*" "lib\features\users\presentation\widgets\" -Force
    Write-Host "✅ User widgets đã được di chuyển" -ForegroundColor Green
}

# User pages
if (Test-Path "lib\views\add_user_page.dart") {
    Move-Item "lib\views\add_user_page.dart" "lib\features\users\presentation\pages\" -Force
    Write-Host "✅ Add user page đã được di chuyển" -ForegroundColor Green
}

if (Test-Path "lib\views\edit_user_page.dart") {
    Move-Item "lib\views\edit_user_page.dart" "lib\features\users\presentation\pages\" -Force
    Write-Host "✅ Edit user page đã được di chuyển" -ForegroundColor Green
}

# 4. Di chuyển Todo-related files
Write-Host "📝 Di chuyển Todo files..." -ForegroundColor Yellow

# Todo repositories
if (Test-Path "lib\repositories\todo_repository.dart") {
    Move-Item "lib\repositories\todo_repository.dart" "lib\features\todos\data\repositories\" -Force
    Write-Host "✅ Todo repository đã được di chuyển" -ForegroundColor Green
}

# Todo services
if (Test-Path "lib\services\todo_service.dart") {
    Move-Item "lib\services\todo_service.dart" "lib\features\todos\data\services\" -Force
    Write-Host "✅ Todo service đã được di chuyển" -ForegroundColor Green
}

# Todo pages
if (Test-Path "lib\views\todo_list_page.dart") {
    Move-Item "lib\views\todo_list_page.dart" "lib\features\todos\presentation\pages\" -Force
    Write-Host "✅ Todo list page đã được di chuyển" -ForegroundColor Green
}

if (Test-Path "lib\views\add_todo_page.dart") {
    Move-Item "lib\views\add_todo_page.dart" "lib\features\todos\presentation\pages\" -Force
    Write-Host "✅ Add todo page đã được di chuyển" -ForegroundColor Green
}

if (Test-Path "lib\views\edit_todo_page.dart") {
    Move-Item "lib\views\edit_todo_page.dart" "lib\features\todos\presentation\pages\" -Force
    Write-Host "✅ Edit todo page đã được di chuyển" -ForegroundColor Green
}

# 5. Di chuyển Course-related files
Write-Host "🎓 Di chuyển Course files..." -ForegroundColor Yellow

# Course repositories
if (Test-Path "lib\repositories\course_repository.dart") {
    Move-Item "lib\repositories\course_repository.dart" "lib\features\courses\data\repositories\" -Force
    Write-Host "✅ Course repository đã được di chuyển" -ForegroundColor Green
}

# Course services
if (Test-Path "lib\services\course_service.dart") {
    Move-Item "lib\services\course_service.dart" "lib\features\courses\data\services\" -Force
    Write-Host "✅ Course service đã được di chuyển" -ForegroundColor Green
}

# Course DTOs
if (Test-Path "lib\dtos\course") {
    Move-Item "lib\dtos\course\*" "lib\features\courses\data\models\" -Force
    Write-Host "✅ Course DTOs đã được di chuyển" -ForegroundColor Green
}

# Course widgets
if (Test-Path "lib\widgets\course") {
    Move-Item "lib\widgets\course\*" "lib\features\courses\presentation\widgets\" -Force
    Write-Host "✅ Course widgets đã được di chuyển" -ForegroundColor Green
}

# Course pages
if (Test-Path "lib\views\course_management_page.dart") {
    Move-Item "lib\views\course_management_page.dart" "lib\features\courses\presentation\pages\" -Force
    Write-Host "✅ Course management page đã được di chuyển" -ForegroundColor Green
}

# 6. Di chuyển demo pages
Write-Host "🎭 Di chuyển Demo pages..." -ForegroundColor Yellow

if (Test-Path "lib\views\bloc_demo_page.dart") {
    if (!(Test-Path "lib\features\shared\presentation\pages")) { 
        New-Item -ItemType Directory -Path "lib\features\shared\presentation\pages" -Force 
    }
    Move-Item "lib\views\bloc_demo_page.dart" "lib\features\shared\presentation\pages\" -Force
    Write-Host "✅ Bloc demo page đã được di chuyển" -ForegroundColor Green
}

if (Test-Path "lib\views\provider_demo_page.dart") {
    Move-Item "lib\views\provider_demo_page.dart" "lib\features\shared\presentation\pages\" -Force
    Write-Host "✅ Provider demo page đã được di chuyển" -ForegroundColor Green
}

if (Test-Path "lib\views\getx_demo_page.dart") {
    Move-Item "lib\views\getx_demo_page.dart" "lib\features\shared\presentation\pages\" -Force
    Write-Host "✅ GetX demo page đã được di chuyển" -ForegroundColor Green
}

# 7. Di chuyển shared widgets
Write-Host "🔧 Di chuyển Shared widgets..." -ForegroundColor Yellow

if (Test-Path "lib\widgets\search_field.dart") {
    Move-Item "lib\widgets\search_field.dart" "lib\shared\widgets\" -Force
    Write-Host "✅ Search field widget đã được di chuyển" -ForegroundColor Green
}

# 8. Cập nhật main.dart
Write-Host "📱 Cập nhật main.dart..." -ForegroundColor Yellow

$mainContent = Get-Content "lib\main.dart" -Raw
$newImport = 'import "features/shared/presentation/pages/home_page.dart";'
$oldImport = 'import "views/home_page.dart";'

if ($mainContent -match $oldImport) {
    $mainContent = $mainContent -replace $oldImport, $newImport
    Set-Content "lib\main.dart" $mainContent
    Write-Host "✅ main.dart đã được cập nhật" -ForegroundColor Green
}

# 9. Xóa thư mục cũ nếu trống
Write-Host "🧹 Dọn dẹp thư mục cũ..." -ForegroundColor Yellow

$oldDirs = @("lib\views", "lib\widgets", "lib\blocs", "lib\services", "lib\repositories", "lib\models", "lib\dtos", "lib\common")

foreach ($dir in $oldDirs) {
    if (Test-Path $dir) {
        $items = Get-ChildItem $dir -Recurse | Where-Object { !$_.PSIsContainer }
        if ($items.Count -eq 0) {
            Remove-Item $dir -Recurse -Force
            Write-Host "✅ Đã xóa thư mục trống: $dir" -ForegroundColor Green
        } else {
            Write-Host "⚠️  Thư mục $dir vẫn còn $($items.Count) file" -ForegroundColor Yellow
        }
    }
}

Write-Host "🎉 Hoàn thành di chuyển cấu trúc thư mục!" -ForegroundColor Green
Write-Host "📋 Bước tiếp theo:" -ForegroundColor Cyan
Write-Host "   1. Kiểm tra các import statements trong code" -ForegroundColor White
Write-Host "   2. Cập nhật các đường dẫn import" -ForegroundColor White
Write-Host "   3. Chạy 'flutter analyze' để kiểm tra lỗi" -ForegroundColor White
Write-Host "   4. Test ứng dụng để đảm bảo hoạt động bình thường" -ForegroundColor White
