// ignore_for_file: use_super_parameters, use_build_context_synchronously
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/decisions_tree/decisions_tree.dart';
import 'package:infise_apps/screens/splash_screen/components/splash_body.dart';
import 'package:infise_apps/utils/widgets/exception_dialog.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  double opacity = 1.0;
  @override
  void initState() {
    initAnimations();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.background,
        ),
        child: Column(
          children: [
            const SizedBox(
              height: 285,
            ),
            Icon(
              Icons.mail,
              size: 80,
              color: Theme.of(context).colorScheme.secondary,
            ),
            Text(
              'Infise',
              style: TextStyle(
                fontFamily: "logofont",
                color: Theme.of(context).colorScheme.secondary,
                fontSize: 32,
              ),
            ),
            const SizedBox(
              height: 163,
            ),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: opacity,
              child: const SplashPageAnimation(),
            ),
          ],
        ),
      ),
    );
  }

  void initAnimations() {
    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        opacity = 0.0;
      });
    });

    Future.delayed(const Duration(seconds: 4), () async {
      ConnectivityResult result = await Connectivity().checkConnectivity();
      if (result == ConnectivityResult.wifi ||
          result == ConnectivityResult.mobile) {
        Navigator.pushReplacement(
          context,
          CupertinoPageRoute(
            builder: (context) => const DecisionsTree(),
          ),
        );
      } else {
        showDialog(
          context: context,
          builder: (context) {
            return ExceptionDialog(
              colorOption: true,
              buttonText: "Yenile",
              ontap: () {
                setState(() {
                  opacity = 1.0;
                  initAnimations();
                });
              },
              errorText: "Lütfen internetinizi kontrol edin.",
              title: "İnternet Hatası",
            );
          },
        );
      }
    });
  }
}
