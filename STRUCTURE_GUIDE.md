# 🏗️ Hướng dẫn cấu trúc thư mục mới

## 📋 Tổng quan
Dự án đã được tổ chức lại theo **Feature-Based Architecture** với **Clean Architecture** principles.

## 🗂️ Cấu trúc mới

```
lib/
├── core/                           # 🎯 Core functionality
│   ├── constants/                  # 📝 App constants
│   │   ├── app_constants.dart     # General app constants
│   │   └── api_constants.dart     # API-related constants
│   ├── utils/                      # 🛠️ Utility functions
│   └── theme/                      # 🎨 App theme
│
├── features/                       # 🚀 Feature-based modules
│   ├── users/                      # 👥 User management
│   │   ├── data/                   # 💾 Data layer
│   │   │   ├── models/             # User data models
│   │   │   ├── repositories/       # User repositories
│   │   │   └── services/           # User services
│   │   ├── presentation/           # 🖥️ UI layer
│   │   │   ├── pages/              # User pages
│   │   │   ├── widgets/            # User-specific widgets
│   │   │   └── blocs/              # User state management
│   │   └── domain/                 # 🧠 Business logic
│   │       └── entities/           # User entities
│   │
│   ├── todos/                      # 📝 Todo management
│   │   ├── data/                   # 💾 Data layer
│   │   ├── presentation/           # 🖥️ UI layer
│   │   └── domain/                 # 🧠 Business logic
│   │
│   └── courses/                    # 🎓 Course management
│       ├── data/                   # 💾 Data layer
│       ├── presentation/           # 🖥️ UI layer
│       └── domain/                 # 🧠 Business logic
│
├── shared/                         # 🔧 Shared components
│   ├── widgets/                    # Common widgets
│   ├── models/                     # Shared models
│   └── common/                     # Common utilities
│       └── api/                    # API client
│
└── main.dart                       # 🚪 App entry point
```

## ✅ Đã hoàn thành

### 1. Cấu trúc thư mục
- ✅ Tạo cấu trúc feature-based
- ✅ Tạo các layer (domain, data, presentation)
- ✅ Tạo core constants

### 2. Models và Entities
- ✅ User entity và model
- ✅ Todo entity và model
- ✅ Course entity và model

### 3. Pages
- ✅ HomePage (shared)
- ✅ UserListPage

### 4. API Client
- ✅ Di chuyển vào shared/common/api

## 🔄 Cần làm tiếp

### 1. Di chuyển các file còn lại
```bash
# User features
lib/blocs/user/* → lib/features/users/presentation/blocs/
lib/repositories/user_repository.dart → lib/features/users/data/repositories/
lib/services/user_service.dart → lib/features/users/data/services/
lib/widgets/user/* → lib/features/users/presentation/widgets/
lib/views/add_user_page.dart → lib/features/users/presentation/pages/
lib/views/edit_user_page.dart → lib/features/users/presentation/pages/

# Todo features
lib/repositories/todo_repository.dart → lib/features/todos/data/repositories/
lib/services/todo_service.dart → lib/features/todos/data/services/
lib/views/todo_list_page.dart → lib/features/todos/presentation/pages/
lib/views/add_todo_page.dart → lib/features/todos/presentation/pages/
lib/views/edit_todo_page.dart → lib/features/todos/presentation/pages/

# Course features
lib/repositories/course_repository.dart → lib/features/courses/data/repositories/
lib/services/course_service.dart → lib/features/courses/data/services/
lib/widgets/course/* → lib/features/courses/presentation/widgets/
lib/views/course_management_page.dart → lib/features/courses/presentation/pages/

# Demo pages
lib/views/bloc_demo_page.dart → lib/features/shared/presentation/pages/
lib/views/provider_demo_page.dart → lib/features/shared/presentation/pages/
lib/views/getx_demo_page.dart → lib/features/shared/presentation/pages/
```

### 2. Cập nhật import statements
Tất cả các import cần được cập nhật để phản ánh cấu trúc mới:

```dart
// Cũ
import 'package:demo_1/models/user.dart';
import 'package:demo_1/blocs/user/user_bloc.dart';

// Mới
import '../../../users/domain/entities/user.dart';
import '../blocs/user_bloc.dart';
```

### 3. Cập nhật main.dart
```dart
// Cũ
import 'views/home_page.dart';

// Mới
import 'features/shared/presentation/pages/home_page.dart';
```

## 🚀 Lợi ích của cấu trúc mới

1. **🎯 Rõ ràng**: Mỗi feature có thư mục riêng
2. **🔧 Dễ bảo trì**: Code liên quan được nhóm lại
3. **📈 Dễ mở rộng**: Thêm feature mới không ảnh hưởng cũ
4. **👥 Team work**: Nhiều developer có thể làm việc song song
5. **🧪 Dễ test**: Tách biệt rõ ràng giữa các layer

## ⚠️ Lưu ý quan trọng

1. **Backup**: Luôn backup code trước khi di chuyển
2. **Test**: Test kỹ sau mỗi bước di chuyển
3. **Import**: Cập nhật tất cả import statements
4. **Dependencies**: Kiểm tra dependencies giữa các feature

## 🎯 Bước tiếp theo

1. Chạy script di chuyển còn lại
2. Cập nhật import statements
3. Chạy `flutter analyze` để kiểm tra lỗi
4. Test ứng dụng
5. Commit thay đổi

## 📞 Hỗ trợ

Nếu gặp vấn đề trong quá trình di chuyển:
1. Kiểm tra đường dẫn import
2. Đảm bảo tất cả file đã được di chuyển
3. Chạy `flutter clean` và `flutter pub get`
4. Kiểm tra console errors
