// ignore_for_file: public_member_api_docs, sort_constructors_first, use_build_context_synchronously, must_be_immutable
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/welcome_screen/welcome_screen.dart';
import 'package:infise_apps/services/exceptions.dart';
import 'package:infise_apps/utils/constants/colors.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';
import 'package:infise_apps/utils/widgets/exception_dialog.dart';

class QuitSheet extends StatelessWidget {
  final UserViewModel usermodel;
  final BuildContext contextt;
  const QuitSheet({
    required this.contextt,
    super.key,
    required this.usermodel,
  });
  void showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const Center(
          child: CupertinoActivityIndicator(),
        );
      },
      barrierDismissible: false,
    );
  }

  Future<bool> cikisYap(BuildContext context) async {
    try {
      var sonuc = await usermodel.signOut();
      if (sonuc) {
        Navigator.popUntil(context, (route) => route.isFirst);
        Navigator.pushReplacement(
            context,
            CupertinoPageRoute(
                builder: (context) => WelcomePage(
                      userModel: usermodel,
                    )));
      }

      return sonuc;
    } on FirebaseAuthException catch (e) {
      debugPrint(e.code);
      showDialog(
        context: context,
        builder: (context) {
          return ExceptionDialog(
            errorText: Hatalar.goster(e.code),
            title: "Oturum Açma Hatası!",
          );
        },
      );
      return false;
    } catch (e) {
      debugPrint(e.toString());
      showDialog(
        context: context,
        builder: (context) {
          return ExceptionDialog(
            errorText: Hatalar.goster(e.toString()),
            title: "Oturum Açma Hatası!",
          );
        },
      );
    }

    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 3.5,
                width: 40,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white),
              )
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          const Icon(LineAwesome.exclamation_circle_solid,
              size: 70, color: AppColors.primarycolor1),
          const SizedBox(
            height: 10,
          ),
          DefaultTextStyle(
            style: const TextStyle(
                color: Colors.white, fontSize: 23, fontFamily: "logofont"),
            child: Text(
              "areyousure".tr(),
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CupertinoButton(
                  pressedOpacity: 0.7,
                  onPressed: () async {
                    Navigator.of(context).pop();
                    await cikisYap(context);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        color: AppColors.primarycolor1,
                        borderRadius: BorderRadius.circular(25)),
                    constraints: const BoxConstraints(maxHeight: 60),
                    alignment: Alignment.center,
                    child: Text(
                      "yes".tr().toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16.0,
                        fontFamily: "logofont",
                      ),
                    ),
                  ),
                ),
                CupertinoButton(
                  pressedOpacity: 0.7,
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(25)),
                    constraints: const BoxConstraints(maxHeight: 60),
                    alignment: Alignment.center,
                    child: Text(
                      "no".tr().toString(),
                      style: const TextStyle(
                        color: AppColors.primarycolor1,
                        fontSize: 16.0,
                        fontFamily: "logofont",
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
