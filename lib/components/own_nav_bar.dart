import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OwnNavBar extends StatefulWidget {
  const OwnNavBar({super.key, required this.onValue});
  final ValueChanged<int> onValue;

  @override
  State<OwnNavBar> createState() => _OwnNavBarState();
}

class _OwnNavBarState extends State<OwnNavBar> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          AnimatedAlign(
            alignment: Alignment(_getAlign(), -1),
            duration: 200.milliseconds,
            child: Container(
              width: 40,
              height: 2,
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: (value) {
              widget.onValue.call(value);
              setState(() {
                currentIndex = value;
              });
            },
            type: BottomNavigationBarType.fixed,
            unselectedItemColor: Get.theme.colorScheme.tertiary,
            unselectedLabelStyle: TextStyle(
              color: Get.theme.colorScheme.tertiary,
            ),
            selectedItemColor: Get.theme.colorScheme.primary,
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                icon: Icon(Icons.menu_book),
                label: "Course",
              ),
              BottomNavigationBarItem(
                icon: GestureDetector(
                  onTap: () {
                    widget.onValue.call(2);
                    setState(() {
                      currentIndex = 2;
                    });
                  },
                  child: Transform.translate(
                    offset: Offset(0, -25),
                    child: Transform.scale(
                      scale: 2,
                      child: AnimatedContainer(
                        duration: 200.milliseconds,
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Get.theme.colorScheme.onTertiary,
                          border: currentIndex == 2
                              ? Border.all(
                                  width: 1.5,
                                  color: Get.theme.colorScheme.primary,
                                )
                              : null,
                        ),
                        child: Center(child: Icon(Icons.search, size: 16)),
                      ),
                    ),
                  ),
                ),
                label: "Search",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.message),
                label: "Message",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "Account",
              ),
            ],
          ),
        ],
      ),
    );
  }

  double _getAlign() {
    return (currentIndex - 2) * 0.44;
  }
}
