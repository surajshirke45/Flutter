import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mypune_app/view/first_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _verticalController;
  late Animation<double> _verticalAnimation;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();

    _verticalController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _verticalAnimation = Tween<double>(begin: 0.0, end: -150.0).animate(
      CurvedAnimation(
        parent: _verticalController,
        curve: Curves.easeInOut,
      ),
    );

    _verticalController.forward();

    _scrollController = ScrollController();

    Future.delayed(const Duration(seconds: 10), () {
      // ignore: use_build_context_synchronously
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const MyPune()),
      );
    });
  }

  @override
  void dispose() {
    _verticalController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              // gradient: LinearGradient(
              //   colors: [Colors.lightBlue[100]!, Colors.white],
              //   begin: Alignment.topCenter,
              //   end: Alignment.bottomCenter,
              // ),
            ),
          ),
          AnimatedBuilder(
            animation: _verticalAnimation,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _verticalAnimation.value),
                child: Center(
                  child: Image.asset(
                    "assets/images/punelogo21.png",
                    width: 300,
                    height: 300,
                  ),
                ),
              );
            },
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              height: 250,
              width: MediaQuery.of(context).size.width,
              child: ListView.builder(
                controller: _scrollController,
                scrollDirection: Axis.horizontal,
                itemCount: 20,
                itemBuilder: (context, index) {
                  return Image.asset(
                    "assets/images/punefinal3.gif",
                    width: MediaQuery.of(context).size.width,
                    fit: BoxFit.fill,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
