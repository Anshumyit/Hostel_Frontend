import 'package:flutter/material.dart';
import 'package:hostalapp/screen/studentScreen/home.dart';

class CustomToolbar extends StatelessWidget implements PreferredSizeWidget {

  final String title;
  final bool showBack;
  final VoidCallback? onBackTap;
  final bool showSearch;
  final VoidCallback? onSearchTap;
  final bool showNotification;
  final int notificationCount;
  final VoidCallback? onNotificationTap;

  const CustomToolbar({
    super.key,
    required this.title,
    this.showBack = false,
    this.onBackTap,
    this.showSearch = false,
    this.onSearchTap,
    this.showNotification = false,
    this.notificationCount = 0,
    this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      leading: showBack
          ? IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: onBackTap ?? () =>  Navigator.pop(context)
      )
          : null,

      // 🏷 TITLE
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      actions: [

        // 🔍 SEARCH
        if (showSearch)
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: onSearchTap,
          ),

        if (showNotification)
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications),
                onPressed: onNotificationTap,
              ),

              if (notificationCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      notificationCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
