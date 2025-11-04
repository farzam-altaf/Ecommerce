import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'screens/products.dart';
import 'screens/cart.dart';
import 'screens/wishlist.dart';
import 'screens/profile.dart';
import 'screens/admin_dashboard.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  List<Widget> get _widgetOptions {
    if (AuthService.isAdmin) {
      return <Widget>[
        ProductListingPage(),
        CartPage(),
        WishlistPage(),
        ProfilePage(),
        AdminDashboard(),
      ];
    } else {
      return <Widget>[
        ProductListingPage(),
        CartPage(),
        WishlistPage(),
        ProfilePage(),
      ];
    }
  }

  List<BottomNavigationBarItem> get _bottomNavItems {
    if (AuthService.isAdmin) {
      return const <BottomNavigationBarItem>[
        BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Products'),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart),
          label: 'Cart',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite),
          label: 'Wishlist',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        BottomNavigationBarItem(icon: Icon(Icons.admin_panel_settings), label: 'Admin'),
      ];
    } else {
      return const <BottomNavigationBarItem>[
        BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Products'),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart),
          label: 'Cart',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite),
          label: 'Wishlist',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ];
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: _bottomNavItems,
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).brightness == Brightness.dark
            ? Colors.white
            : Theme.of(context).primaryColor,
        onTap: _onItemTapped,
      ),
    );
  }
}
