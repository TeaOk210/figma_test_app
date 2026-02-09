import 'package:flutter/material.dart';

class Gap extends StatelessWidget {

  final double? v;
  final double? h;
  final double? gap;

  const Gap({super.key, this.gap, this.v, this.h});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: gap ?? h,
      height: gap ?? v,
    );
  }
}

class VGap extends StatelessWidget {

  final double v;

  const VGap(this.v, {super.key});

  @override
  Widget build(BuildContext context) {
    return Gap(
      v: v,
    );
  }
}


class HGap extends StatelessWidget {

  final double h;

  const HGap(this.h, {super.key});

  @override
  Widget build(BuildContext context) {
    return Gap(
      h: h,
    );
  }
}