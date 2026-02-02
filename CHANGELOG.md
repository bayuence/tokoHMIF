# Changelog

All notable changes to this project will be documented in this file.

## [2.0.0] - 2026-02-02

### 🎯 Major Changes - Refactoring ke Arsitektur MVC + API Backend

### Added
- ✨ **Arsitektur MVC**: Implementasi pola Model-View-Controller
  - Folder `controller/` untuk business logic
  - Folder `views/` untuk UI (renamed dari `pages/`)
  - Folder `models/` untuk data models
  
- 🌐 **API Backend PHP**:
  - `api_toko_hmif/config.php` - Database configuration
  - `api_toko_hmif/login.php` - Login endpoint
  - `api_toko_hmif/register.php` - Register endpoint
  - `api_toko_hmif/getBarang.php` - Get merchandise endpoint
  - `api_toko_hmif/database.sql` - Database schema & sample data
  - `api_toko_hmif/README.md` - API documentation

- 🎮 **Controllers**:
  - `AuthController` - Handle authentication (login, register, logout)
  - `MerchandiseController` - Handle merchandise data from API
  - `TransactionController` - Handle transaction operations

- 📦 **Enhanced Models**:
  - `Merchandise.fromJson()` - Parse JSON from API
  - `Merchandise.toJson()` - Convert to JSON
  - Added `id` and `stok` fields

- 📚 **Documentation**:
  - Comprehensive README.md with setup instructions
  - API documentation in api_toko_hmif/README.md
  - This CHANGELOG.md

### Changed
- 🔄 **Folder Structure**:
  - Renamed `lib/pages/` → `lib/views/`
  - All imports updated accordingly

- 🔌 **Dependencies**:
  - Added `http: ^1.2.0` for API calls

- 🎨 **Views Updated**:
  - `LoginPage`: Now uses `AuthController` instead of direct database access
  - `RegisterPage`: Now uses `AuthController`
  - `HomePage`: Uses `AuthController` for user data and logout
  - `MerchandiseListPage`: Fetches data from API using `MerchandiseController`
  - `TransactionPage`: Uses `AuthController` and `TransactionController`
  - `TransactionHistoryPage`: Uses `TransactionController`

- 🔐 **Authentication Flow**:
  - Primary: API-based authentication
  - Fallback: Local SQLite database
  - Session management via `AuthController`

- 📊 **Data Source**:
  - Merchandise: From API (real-time updates)
  - Transactions: Local database (offline support)
  - User session: SharedPreferences

### Fixed
- ✅ Proper error handling for network requests
- ✅ Loading states for async operations
- ✅ Retry mechanism for failed API calls

### Technical Details

#### New File Structure
```
lib/
├── controller/
│   ├── auth_controller.dart          [NEW]
│   ├── merchandise_controller.dart   [NEW]
│   └── transaction_controller.dart   [NEW]
├── views/                             [RENAMED from pages/]
│   ├── home_page.dart                [UPDATED]
│   ├── login_page.dart               [UPDATED]
│   ├── register_page.dart            [UPDATED]
│   ├── merchandise_list_page.dart    [UPDATED]
│   ├── transaction_page.dart         [UPDATED]
│   ├── transaction_summary_page.dart
│   └── transaction_history_page.dart [UPDATED]
├── models/
│   └── merchandise.dart              [UPDATED]
├── database/
│   └── database_helper.dart
└── main.dart                         [UPDATED]

api_toko_hmif/                         [NEW]
├── config.php
├── login.php
├── register.php
├── getBarang.php
├── database.sql
└── README.md
```

#### Updated Dependencies
```yaml
dependencies:
  http: ^1.2.0  # NEW
```

## [1.0.0] - Initial Release

### Added
- Basic Flutter project structure
- Login & Register functionality with local SQLite
- Merchandise list with dummy data
- Transaction form
- Transaction summary
- Transaction history
- Local database for users and transactions

---

### Legend
- ✨ New feature
- 🔄 Changed
- 🐛 Bug fix
- 🔐 Security
- 📚 Documentation
- 🎨 UI/UX improvements
- 🌐 API related
- 🎮 Controller/Logic
- 📦 Model/Data structure
