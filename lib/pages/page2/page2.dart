import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:figma_test_app/widgets/bottom_nav/bottom_nav.dart';
import 'package:figma_test_app/widgets/gap/gap.dart';
import 'package:figma_test_app/widgets/logo/logo.dart';

@RoutePage(name: 'Page2Route')
class Page2Page extends StatefulWidget {
  const Page2Page({super.key});

  @override
  State<Page2Page> createState() => _Page2PageState();
}

class _Page2PageState extends State<Page2Page> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() => _counter++);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Counter: $_counter',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const VGap(20),
                    AppLogo(
                      onTap: _incrementCounter,
                      primaryColor: const Color(0xFF929292),
                      secondaryColor: const Color(0xFF929292),
                    ),
                  ],
                ),
              ),
              const VGap(24),
              const BottomNav(activeTab: AppTab.page2),
            ],
          ),
        ),
      ),
    );
  }
}
