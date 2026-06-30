import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../core/constants/app_colors.dart';

class BottomNavBar extends HookConsumerWidget {
  const BottomNavBar({super.key});

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
    required ValueNotifier<int> selectedIndexState,
  }) {
    final isSelected = selectedIndexState.value == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => selectedIndexState.value = index,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.6),
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.6),
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndexState = useState(0);
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    const barHeight = 72.0;

    return Stack(
      alignment: Alignment.bottomCenter,
      clipBehavior: Clip.none,
      children: [
        CustomPaint(
          size: Size(
            MediaQuery.of(context).size.width,
            barHeight + bottomPadding,
          ),
          painter: NavCurvePainter(),
        ),

        SizedBox(
          height: barHeight + bottomPadding,
          child: Padding(
            padding: EdgeInsets.only(bottom: bottomPadding),
            child: Row(
              children: [
                _buildNavItem(
                  icon: Icons.home_filled,
                  label: 'Home',
                  index: 0,
                  selectedIndexState: selectedIndexState,
                ),
                _buildNavItem(
                  icon: Icons.celebration,
                  label: 'Party',
                  index: 1,
                  selectedIndexState: selectedIndexState,
                ),

                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      SizedBox(height: 28),
                      Text(
                        'Go Live',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                _buildNavItem(
                  icon: Icons.near_me_rounded,
                  label: 'Chats',
                  index: 2,
                  selectedIndexState: selectedIndexState,
                ),
                _buildNavItem(
                  icon: Icons.person_rounded,
                  label: 'Profile',
                  index: 3,
                  selectedIndexState: selectedIndexState,
                ),
              ],
            ),
          ),
        ),

        Positioned(
          top: -25,
          child: GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Go Live stream is a mock action for this demo.',
                  ),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Center(
                child: Icon(
                  Icons.sensors_rounded,
                  color: AppColors.primaryGreen,
                  size: 24,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class NavCurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: AppColors.greenGradient,
      ).createShader(Rect.fromLTRB(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, 0);

    final width = size.width;
    final height = size.height;
    final center = width / 2;

    path.lineTo(center - 45, 0);

    path.cubicTo(center - 30, 0, center - 28, 28, center, 28);
    path.cubicTo(center + 28, 28, center + 30, 0, center + 45, 0);

    path.lineTo(width, 0);

    const radius = 24.0;
    path.lineTo(width, height - radius);
    path.quadraticBezierTo(width, height, width - radius, height);

    path.lineTo(radius, height);

    path.quadraticBezierTo(0, height, 0, height - radius);

    path.lineTo(0, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
