// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/inchat_screen/components/jumping_dot.dart';
import 'package:infise_apps/utils/constants/colors.dart';

class ChatBubble extends StatelessWidget {
  final Widget text;
  final bool isresponse;
  final int delay;

  const ChatBubble(
      {super.key,
      required this.text,
      required this.isresponse,
      this.delay = 0});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Align(
        alignment: isresponse ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
          decoration: BoxDecoration(
            color: AppColors.primarycolor1,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(isresponse ? 12 : 0),
              topLeft: const Radius.circular(12),
              topRight: const Radius.circular(12),
              bottomRight: Radius.circular(isresponse ? 0 : 12),
            ),
          ),
          child: text,
        ),
      ),
    );
  }
}

class DelayedProgressIndicator extends StatefulWidget {
  final Duration duration;
  final Widget child;

  const DelayedProgressIndicator({
    super.key,
    required this.duration,
    required this.child,
  });

  @override
  _DelayedProgressIndicatorState createState() =>
      _DelayedProgressIndicatorState();
}

class _DelayedProgressIndicatorState extends State<DelayedProgressIndicator> {
  bool showProgress = true;

  @override
  void initState() {
    super.initState();

    Future.delayed(widget.duration, () {
      if (mounted) {
        setState(() {
          showProgress = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return showProgress ? const JumpingDotProgressIndicator() : widget.child;
  }
}

class DelayedChatBubble extends StatelessWidget {
  final int delay;
  const DelayedChatBubble({
    super.key,
    this.delay = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            decoration: const BoxDecoration(
              color: AppColors.primarycolor1,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(0),
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            ),
            child: DelayedProgressIndicator(
                duration: Duration(seconds: delay), child: const Text(""))),
      ),
    );
  }
}
