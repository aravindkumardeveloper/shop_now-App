import 'package:flutter/material.dart';
import 'package:shop_now/Screens/login.dart';
import 'package:shop_now/screens/cart.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(  backgroundColor: Color(0xffFFFFFF),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage('assets/images/profile.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Korumilli Aravind Kumar",style:
                      TextStyle(
                        color: Colors.white,
                        fontSize: 15
                      ),
                    ),
                    Text("Narsingi",style:
                    TextStyle(
                        color: Colors.white,
                        fontSize: 15
                    ),
                    )
                  ],
                )
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.favorite),
            title: Text("My Favorites"),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: Icon(Icons.wallet),
            title: Text("wallet"),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: Icon(Icons.delivery_dining),
            title: Text("My Orders"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>CartScreen()));

            },
          ),
          ListTile(
            leading: Icon(Icons.notes),
            title: Text("Customer Support"),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: Icon(Icons.lock),
            title: Text("Privacy policy"),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text("Settings"),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          SizedBox(
            height: 70.0
          ),
          ListTile(
            leading: Icon(Icons.login),
            title: Text("Logout"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
            },
          ),
          Container(
            margin: EdgeInsets.only(top: 100.0),
            child: Image.asset('assets/images/drawer_image.png',width: 150.0,height: 50.0,),
          )

        ],
      ),
    );
  }
}
