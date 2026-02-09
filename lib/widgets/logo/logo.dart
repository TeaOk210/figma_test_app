import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.onTap,
    this.size = 96,
    this.overlap = 48,
    this.leftOffset = Offset.zero,
    this.rightOffset = Offset.zero,
    required this.primaryColor,
    required this.secondaryColor,
  });

  final VoidCallback? onTap;
  final double size;
  final double overlap;
  final Offset leftOffset;
  final Offset rightOffset;
  final Color primaryColor;
  final Color secondaryColor;

  @override
  Widget build(BuildContext context) {
    final rightSize = size * 0.95;
    final width = size + rightSize - overlap;
    final height = math.max(size, rightSize);
    final leftCenterShift = -(rightSize - overlap) / 2;
    final rightCenterShift = (size - overlap) / 2;

    final logo = SizedBox(
      width: width,
      height: height,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Transform.translate(
            offset: Offset(leftCenterShift + leftOffset.dx, leftOffset.dy),
            child: _LogoPiece(
              assetPath: 'assets/svg/logo_left.svg',
              color: primaryColor,
              size: size,
            ),
          ),
          Transform.translate(
            offset: Offset(rightCenterShift + rightOffset.dx, rightOffset.dy),
            child: _LogoPiece(
              assetPath: 'assets/svg/logo_right.svg',
              color: secondaryColor,
              size: rightSize,
            ),
          ),
        ],
      ),
    );

    if (onTap == null) {
      return logo;
    }

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: logo,
    );
  }
}

class _LogoPiece extends StatelessWidget {
  const _LogoPiece({
    required this.assetPath,
    required this.color,
    required this.size,
  });

  final String assetPath;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetPath,
      height: size,
      width: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}
