# Admin Dashboard and Auth Roles Implementation

## Steps to Complete

- [x] Update pubspec.yaml to add cloud_firestore and firebase_storage dependencies
- [x] Extend AuthService to include user roles (admin/user) with Firestore integration
- [x] Create lib/services/firestore_service.dart for product CRUD operations
- [x] Create lib/screens/admin_dashboard.dart for product upload with image handling
- [x] Update lib/screens/products.dart to fetch products from Firestore instead of dummy data
- [x] Add admin access in lib/home.dart (conditional admin tab/button)
- [x] Update lib/screens/profile.dart to show user role and admin link if applicable
- [x] Update lib/main.dart to add admin dashboard route
- [x] Run flutter pub get to install new dependencies
- [x] Test admin role assignment, product upload, and Firestore integration
