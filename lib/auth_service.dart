import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  static String? _username;
  static String? _email;
  static String? _role;
  static bool _isSignedIn = false;

  static Map<String, String>? get currentUser {
    if (_isSignedIn) {
      return {
        'username': _username ?? '',
        'email': _email ?? '',
        'role': _role ?? 'user',
      };
    }
    return null;
  }

  static String get role => _role ?? 'user';

  static bool get isAdmin => _role == 'admin';

  static Future<void> updateUserFromFirebase(User user) async {
    _email = user.email;
    _username = user.displayName ?? ''; // username may be null if not set
    _isSignedIn = true;

    // Fetch user role from Firestore based on email
    await _fetchUserRole(user.email!);
  }

  static Future<void> _fetchUserRole(String email) async {
    try {
      QuerySnapshot userQuery = await FirebaseFirestore.instance
          .collection('users')
          .where('email', isEqualTo: email)
          .get();

      if (userQuery.docs.isNotEmpty) {
        DocumentSnapshot userDoc = userQuery.docs.first;
        _role = userDoc['role'] ?? 'user';
      } else {
        // If user document doesn't exist, create it with default role
        await FirebaseFirestore.instance.collection('users').add({
          'email': _email,
          'username': _username,
          'role': 'user',
          'createdAt': FieldValue.serverTimestamp(),
        });
        _role = 'user';
      }
    } catch (e) {
      print('Error fetching user role: $e');
      _role = 'user'; // Default to user if error
    }
  }

  static Future<void> assignAdminRole(String email) async {
    try {
      QuerySnapshot userQuery = await FirebaseFirestore.instance
          .collection('users')
          .where('email', isEqualTo: email)
          .get();

      if (userQuery.docs.isNotEmpty) {
        await userQuery.docs.first.reference.update({
          'role': 'admin',
        });
        if (FirebaseAuth.instance.currentUser?.email == email) {
          _role = 'admin';
        }
      }
    } catch (e) {
      print('Error assigning admin role: $e');
    }
  }

  static bool isSignedIn() {
    User? user = FirebaseAuth.instance.currentUser;
    return user != null;
  }

  static void signOut() {
    _isSignedIn = false;
    _username = null;
    _email = null;
    _role = null;
  }
}
