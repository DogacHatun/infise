// ignore_for_file: use_build_context_synchronously, unnecessary_null_comparison, prefer_if_null_operators

import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/services/exceptions.dart';
import 'package:infise_apps/utils/models/user_model.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';
import 'package:infise_apps/utils/widgets/exception_dialog.dart';
import 'package:infise_apps/utils/widgets/orcontinuew.dart';
import 'package:infise_apps/utils/widgets/sign_button.dart';
import 'package:infise_apps/utils/widgets/sign_textfield.dart';
import 'package:provider/provider.dart' as pv;

class SignInScreen extends StatefulWidget {
  const SignInScreen({
    super.key,
  });

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  @override
  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  void showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const Center(
          child: CupertinoActivityIndicator(),
        );
      },
      barrierDismissible: false, // Kullanıcının dışarı tıklamasını engeller.
    );
  }

  Future<void> girisYap(
    String email,
    String password,
  ) async {
    try {
      final usermodel = pv.Provider.of<UserViewModel>(context, listen: false);
      UserModel? girisyapanuser =
          await usermodel.signInWithEmailAndPassword(email, password);

      if (girisyapanuser != null) {
        debugPrint('Oturum açan user id ${girisyapanuser.userID}');
        Navigator.of(context).pop();
      } else {
        setState(() {});
      }
    } on FirebaseAuthException catch (e) {
      Navigator.of(context).pop();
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
    } catch (e) {
      Navigator.of(context).pop();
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
  }

  void googleIleGiris(context) async {
    try {
      debugPrint("Google ile giriş fonksiyonu çağrıldı.");
      final usermodel = pv.Provider.of<UserViewModel>(context, listen: false);
      UserModel? user = await usermodel.signInWithGoogle();
      if (user != null) {
        debugPrint("Oturum açıldı: ${user.userID}");
      } else {
        debugPrint("Google ile giriş başarısız.");
      }
    } catch (e) {
      showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text("Kullanıcı Oluşturma Hatası!"),
              content: Text(Hatalar.goster(e.toString())),
              actions: [
                TextButton(onPressed: () {}, child: const Text("Tamam"))
              ],
            );
          });
    }
  }

  @override
  Widget build(BuildContext context) {
    final usermodel = pv.Provider.of<UserViewModel>(context, listen: false);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 35.0),
                child: Text(
                  "signin".tr(),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.secondary,
                    fontFamily: "logofont",
                    fontSize: 50,
                  ),
                ),
              ),
            ),
            Column(mainAxisAlignment: MainAxisAlignment.start, children: [
              SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 60,
                      ),
                      SignUpTextField(
                        errorText: usermodel.emailHata != null
                            ? usermodel.emailHata
                            : null,
                        controller: emailcontroller,
                        icon: EvaIcons.email_outline,
                        hintText: "gmail".tr(),
                        obscuretext: false,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      SignUpTextField(
                        errorText: usermodel.passHata != null
                            ? usermodel.passHata
                            : null,
                        controller: passwordcontroller,
                        hintText: "password".tr(),
                        icon: EvaIcons.lock_outline,
                        obscuretext: true,
                        showObscureToggle: true,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 11, right: 10),
                            child: CupertinoButton(
                              onPressed: () {},
                              child: Text(
                                "i_forgot_my_pass".tr(),
                                style: TextStyle(
                                  fontFamily: "logofont",
                                  fontSize: 15,
                                  color:
                                      Theme.of(context).colorScheme.secondary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      SignButton(
                          text: "login".tr().toString(),
                          onTap: () async {
                            await girisYap(
                              emailcontroller.text,
                              passwordcontroller.text,
                            );
                          }),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        "or".tr().toString(),
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.secondary,
                            fontFamily: "logofont",
                            fontSize: 18),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Platform.isAndroid
                              ? OrContinueW(
                                  ontap: () {},
                                  icon: const Icon(Bootstrap.facebook),
                                  text: "Facebook",
                                  heroTag: "facebook1",
                                )
                              : OrContinueW(
                                  ontap: () {
                                    // Apple butonu tıklama işlemleri
                                  },
                                  icon: const Icon(Bootstrap.apple),
                                  text: "Apple",
                                  heroTag: "apple1",
                                ),
                          OrContinueW(
                            ontap: () => googleIleGiris(context),
                            icon: const Icon(EvaIcons.google),
                            text: "Google",
                            heroTag: "google1",
                          ),
                        ],
                      ),
                    ],
                  ))
            ])
          ],
        ),
      ),
    );
  }
}
