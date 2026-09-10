import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/utils/constants/colors.dart';

class ContinueButton extends StatelessWidget {
  final Function()? ontap;
  final IconData icon;
  const ContinueButton({
    super.key,
    this.ontap,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
        onPressed: ontap,
        pressedOpacity: 0.8,
        child: Container(
          height: 70.0,
          width: 70.0,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: AppColors.primarycolor1),
          child: Center(
            child: Icon(
              icon,
              color: Colors.white,
              size: 30,
            ),
          ),
        ));

    // Container(
    //   height: 60.0,
    //   width: 120.0,
    //   child: ElevatedButton(
    //     onPressed: ontap,
    //     style: ElevatedButton.styleFrom(
    //       side: const BorderSide(color: Colors.white),
    //       splashFactory: NoSplash.splashFactory,
    //       backgroundColor: Theme.of(context).colorScheme.primary,
    //       shape: RoundedRectangleBorder(
    //         borderRadius: BorderRadius.circular(10.0),
    //       ),
    //     ),
    //     child: Column(
    //       mainAxisAlignment: MainAxisAlignment.center,
    //       children: [
    //         Icon(
    //           icon,
    //           size: 45,
    //           color: Theme.of(context).colorScheme.secondary,
    //         ),
    //       ],
    //     ),
    //   ),
    // );
  }
}
