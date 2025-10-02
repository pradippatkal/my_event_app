// import 'package:flutter/material.dart';

// class SideView extends StatelessWidget {
//   final String imagePath;
//   final String title;
//   final String subtitle;

//   const SideView({super.key, required this.imagePath, required this.title, required this.subtitle});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: const Color(0xFFF9F9F9),
//       child: Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Image.asset(imagePath, width: MediaQuery.of(context).size.width / 2, height: 600),
//             const SizedBox(height: 24),
//             Text(title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 8),
//             Text(subtitle, style: const TextStyle(fontSize: 16, color: Colors.black54)),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class SideView extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;

  const SideView({super.key, required this.imagePath, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Expanded(
      child: Container(
        width: double.infinity,
        color: const Color(0xFFF9F9F9),
        // padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: screenWidth * 0.6,
                  maxHeight: screenHeight * 0.6,
                ),
                child: Image.asset(imagePath, fit: BoxFit.contain),
              ),
              const SizedBox(height: 32),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black54),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
