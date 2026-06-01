import 'package:flutter/cupertino.dart';

class NavbarAvatar extends StatelessWidget {
  const NavbarAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Container(
        child: Image.network('https://nif.org/wp-content/uploads/2023/12/349-3499617_person-placeholder-person-placeholder.png', width: 30, height: 30),
      ),
    );
  }
}