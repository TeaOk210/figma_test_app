import 'package:auto_route/auto_route.dart';
import 'package:figma_test_app/widgets/gap/gap.dart';
import 'package:flutter/material.dart';

import 'package:figma_test_app/widgets/bottom_nav/bottom_nav.dart';
import 'package:figma_test_app/widgets/logo/logo.dart';

enum _LogoHighlight { none, right, all }

@RoutePage(name: 'Page1Route')
class Page1Page extends StatefulWidget {
  const Page1Page({super.key});

  @override
  State<Page1Page> createState() => _Page1PageState();
}

class _Page1PageState extends State<Page1Page> {
  static const _baseColor = Color(0xFF929292);
  static const _leftActiveColor = Color(0xFF040303);
  static const _rightActiveColor = Color(0xFF3F2626);

  _LogoHighlight _highlight = _LogoHighlight.none;

  void _handleLogoTap() {
    setState(() {
      switch (_highlight) {
        case _LogoHighlight.none:
          _highlight = _LogoHighlight.right;
          break;
        case _LogoHighlight.right:
          _highlight = _LogoHighlight.all;
          break;
        case _LogoHighlight.all:
          break;
      }
    });
  }

  Color get _leftColor =>
      _highlight == _LogoHighlight.all ? _leftActiveColor : _baseColor;

  Color get _rightColor =>
      _highlight == _LogoHighlight.none ? _baseColor : _rightActiveColor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Center(
                  child: AppLogo(
                    onTap: _handleLogoTap,
                    primaryColor: _leftColor,
                    secondaryColor: _rightColor,
                  ),
                ),
              ),
              const VGap(24),
              const BottomNav(activeTab: AppTab.page1),
            ],
          ),
        ),
      ),
    );
  }
}
