// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';

class DotWidget extends StatelessWidget {
  const DotWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:
          const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
      height: 5,
      width: 5,
    );
  }
}

class JumpingDot extends StatelessWidget {
  final AnimationController animationController;
  final int delay;

  const JumpingDot({
    super.key,
    required this.animationController,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
        return Transform.translate(
          offset:
              Offset(0, -5 * animationController.value * (1 - (delay / 800))),
          child: const DotWidget(),
        );
      },
    );
  }
}

class JumpingDotProgressIndicator extends StatefulWidget {
  const JumpingDotProgressIndicator({super.key});

  @override
  _JumpingDotProgressIndicatorState createState() =>
      _JumpingDotProgressIndicatorState();
}

class _JumpingDotProgressIndicatorState
    extends State<JumpingDotProgressIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 30,
      height: 30,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          JumpingDot(animationController: _animationController, delay: 0),
          const SizedBox(width: 2),
          JumpingDot(animationController: _animationController, delay: 800),
          const SizedBox(width: 2),
          JumpingDot(animationController: _animationController, delay: 1600),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
