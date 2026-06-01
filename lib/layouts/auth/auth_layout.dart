import 'package:e301_login/widgets/background_image.dart';
import 'package:e301_login/widgets/custom_title.dart';
import 'package:e301_login/widgets/links_bar.dart';
import 'package:flutter/material.dart';

class AuthLayout extends StatelessWidget {
  final Widget child;
  const AuthLayout({
    super.key, 
    required this.child
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xFF1E0E05),
      body: Scrollbar(
        child: ListView(
          children: [
            (size.width > 1000)
                ? _DesktopBody(child: child)
                : _MobileBody(child: child),
            
            // Linksbar
            const LinksBar(),
          ],
        ),
      ),
    );
  }
}

class _MobileBody extends StatelessWidget {
  final Widget child;

  const _MobileBody({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF2A1508), // Color chocolate profundo
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomTitle(),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            height: 420,
            child: child,
          ),
          const SizedBox(height: 20),
          const SizedBox(
            width: double.infinity,
            height: 350,
            child: BackgroundImage(),
          ),
        ],
      ),
    );
  }
}

class _DesktopBody extends StatelessWidget {
  final Widget child;

  const _DesktopBody({required this.child});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      width: size.width,
      height: size.height * 0.9,
      color: const Color(0xFF1E0E05),
      child: Row(
        children: [
          // Imagen
          const Expanded(child: BackgroundImage()),
          // View
          Container(
            color: const Color(0xFF2A1508), // Color chocolate profundo
            width: 500,
            height: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomTitle(),
                const SizedBox(height: 40),
                Expanded(
                  child: child,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}