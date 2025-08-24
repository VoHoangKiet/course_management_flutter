# Flutter Project Structure

## Overview
This project follows a **Feature-Based Architecture** with **Clean Architecture** principles, organized by business features rather than technical layers.

## Directory Structure

```
lib/
├── core/                           # Core functionality
│   ├── constants/                  # App constants
│   │   ├── app_constants.dart     # General app constants
│   │   └── api_constants.dart     # API-related constants
│   ├── utils/                      # Utility functions
│   └── theme/                      # App theme configuration
│
├── features/                       # Feature-based modules
│   ├── users/                      # User management feature
│   │   ├── data/                   # Data layer
│   │   │   ├── models/             # User data models
│   │   │   ├── repositories/       # User repositories
│   │   │   └── services/           # User services
│   │   ├── presentation/           # UI layer
│   │   │   ├── pages/              # User pages
│   │   │   ├── widgets/            # User-specific widgets
│   │   │   └── blocs/              # User state management
│   │   └── domain/                 # Business logic
│   │       └── entities/           # User entities
│   │
│   ├── todos/                      # Todo management feature
│   │   ├── data/                   # Data layer
│   │   ├── presentation/           # UI layer
│   │   └── domain/                 # Business logic
│   │
│   └── courses/                    # Course management feature
│       ├── data/                   # Data layer
│       ├── presentation/           # UI layer
│       └── domain/                 # Business logic
│
├── shared/                         # Shared components
│   ├── widgets/                    # Common widgets
│   ├── models/                     # Shared models
│   └── common/                     # Common utilities
│       └── api/                    # API client
│
└── main.dart                       # App entry point
```

## Architecture Principles

### 1. Feature-Based Organization
- Each business feature (users, todos, courses) has its own directory
- Features are independent and can be developed/maintained separately
- Clear separation of concerns within each feature

### 2. Clean Architecture Layers
- **Domain Layer**: Business entities and business logic
- **Data Layer**: Data models, repositories, and services
- **Presentation Layer**: UI components, pages, and state management

### 3. Dependency Direction
- Domain layer has no dependencies on other layers
- Data layer depends only on domain layer
- Presentation layer depends on data and domain layers

## Benefits

1. **Maintainability**: Easy to locate and modify code related to specific features
2. **Scalability**: New features can be added without affecting existing ones
3. **Testability**: Clear separation makes unit testing easier
4. **Team Collaboration**: Different developers can work on different features
5. **Code Reusability**: Shared components can be easily identified and reused

## Migration Status

This is a work in progress. The following files have been moved:
- ✅ User entity and model
- ✅ Todo entity and model  
- ✅ Course entity and model
- ✅ HomePage
- ✅ UserListPage

## Next Steps

1. Move remaining pages and widgets to their respective feature directories
2. Update import statements throughout the codebase
3. Move and reorganize bloc files
4. Update main.dart to use new structure
5. Test that all functionality works with new structure

## Import Guidelines

When importing between features, use relative paths:
```dart
// From users feature to courses feature
import '../../../courses/domain/entities/course.dart';

// From shared to features
import '../features/users/presentation/pages/user_list_page.dart';
```
