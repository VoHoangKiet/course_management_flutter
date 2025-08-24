# Di chuyển cấu trúc thư mục Flutter
Write-Host "🚀 Bắt đầu di chuyển..." -ForegroundColor Green

# Di chuyển API client
if (Test-Path "lib\common\api") {
    if (!(Test-Path "lib\shared\common\api")) { 
        New-Item -ItemType Directory -Path "lib\shared\common\api" -Force 
    }
    Move-Item "lib\common\api\*" "lib\shared\common\api\" -Force
    Write-Host "✅ API client moved" -ForegroundColor Green
}

# Di chuyển User files
if (Test-Path "lib\blocs\user") {
    Move-Item "lib\blocs\user\*" "lib\features\users\presentation\blocs\" -Force
}

if (Test-Path "lib\repositories\user_repository.dart") {
    Move-Item "lib\repositories\user_repository.dart" "lib\features\users\data\repositories\" -Force
}

if (Test-Path "lib\services\user_service.dart") {
    Move-Item "lib\services\user_service.dart" "lib\features\users\data\services\" -Force
}

# Di chuyển Todo files
if (Test-Path "lib\repositories\todo_repository.dart") {
    Move-Item "lib\repositories\todo_repository.dart" "lib\features\todos\data\repositories\" -Force
}

if (Test-Path "lib\services\todo_service.dart") {
    Move-Item "lib\services\todo_service.dart" "lib\features\todos\data\services\" -Force
}

Write-Host "🎉 Hoàn thành!" -ForegroundColor Green
