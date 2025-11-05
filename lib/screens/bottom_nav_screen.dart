import 'package:flutter/material.dart';
import 'package:renderly/screens/home_screen.dart';
import 'package:renderly/screens/image_download_screen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  _BottomNavBarState createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _currentIndex = 0; 

  final List<Widget> _screens = [
    HomeScreen(),
    ImageDownloadScreen(),
    Text("History"),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF020912),
      body: _screens[_currentIndex],
      bottomNavigationBar: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
            child: Container(
              height: 70,
              margin: EdgeInsets.only(top: 30),
              decoration: BoxDecoration(
                color: Color(0xFF161B22),
                borderRadius: BorderRadius.circular(30),
              ),
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: Icon(Icons.home, color: Colors.white),
                    onPressed: () => _onTabTapped(0),
                  ),
                  SizedBox(width: 60), // spacing for camera button
                  IconButton(
                    icon: Icon(Icons.history, color: Colors.white),
                    onPressed: () => _onTabTapped(2),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: -3,
            child: GestureDetector(
              onTap: () => _onTabTapped(1),
              child: Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Colors.blueAccent, Colors.lightBlueAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(color: Colors.black, width: 4),
                ),
                child: Icon(Icons.camera_alt, size: 40, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// import 'camera_screen.dart';
// import 'home_screen.dart';
// import 'settings_screen.dart';

// class BottomNavBar extends StatefulWidget {
//   @override
//   _BottomNavBarState createState() => _BottomNavBarState();
// }

// class _BottomNavBarState extends State<BottomNavBar> {
//   int _currentIndex = 1; // Default to Camera

//   final List<Widget> _screens = [
//     HomeScreen(),
//     CameraScreen(),
//     SettingsScreen(),
//   ];

//   void _onTabTapped(int index) {
//     setState(() {
//       _currentIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: _screens[_currentIndex],
//       bottomNavigationBar: Stack(
//         alignment: Alignment.bottomCenter,
//         children: [
//           Container(
//             height: 70,
//             margin: EdgeInsets.only(top: 30),
//             decoration: BoxDecoration(
//               color: Color(0xFF161B22),
//               borderRadius: BorderRadius.circular(30),
//             ),
//             padding: EdgeInsets.symmetric(horizontal: 40),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 IconButton(
//                   icon: Icon(Icons.home, color: Colors.white),
//                   onPressed: () => _onTabTapped(0),
//                 ),
//                 SizedBox(width: 60), // spacing for camera button
//                 IconButton(
//                   icon: Icon(Icons.settings, color: Colors.white),
//                   onPressed: () => _onTabTapped(2),
//                 ),
//               ],
//             ),
//           ),
//           Positioned(
//             top: -10,
//             child: GestureDetector(
//               onTap: () => _onTabTapped(1),
//               child: Container(
//                 height: 90,
//                 width: 90,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: LinearGradient(
//                     colors: [Colors.blueAccent, Colors.lightBlueAccent],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   border: Border.all(color: Colors.black, width: 4),
//                 ),
//                 child: Icon(Icons.camera_alt, size: 40, color: Colors.white),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
// Container(
//       width: 70.w,
//       height: 100.h,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10.r),
//         border: Border.all(color: Colors.grey, width: 2.w),
//       ),
//     );
