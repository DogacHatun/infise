// ignore_for_file: use_build_context_synchronously

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/signup_screen/components/modal_bottomsheet.dart';
import 'package:infise_apps/services/exceptions.dart';
import 'package:infise_apps/services/firebase_services/firebase_auth_service.dart';
import 'package:infise_apps/utils/constants/colors.dart';
import 'package:infise_apps/utils/models/user_model.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';
import 'package:infise_apps/utils/widgets/exception_dialog.dart';
import 'package:infise_apps/utils/widgets/sign_button.dart';
import 'package:infise_apps/utils/constants/textstyles.dart';
import 'package:infise_apps/utils/widgets/sign_textfield.dart';
import 'package:icons_plus/icons_plus.dart';

class SignUpPage extends StatefulWidget {
  final UserViewModel usermodel;
  final Function ontap;
  final bool isSignIn;
  const SignUpPage({
    super.key,
    required this.usermodel,
    required this.ontap,
    this.isSignIn = true,
  });

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController namecontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController surnamecontroller = TextEditingController();
  TextEditingController telcontroller = TextEditingController();

  AuthServices authServices = AuthServices();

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

  Future kayitOl(String email, String password, String name, String surname,
      String telephone) async {
    try {
      showLoadingDialog(context);
      UserModel? olusturulanUser = await widget.usermodel
          .createUserWithEmailAndPassword(
              email, password, name, surname, telephone);
      if (olusturulanUser != null) {
        debugPrint('Oturum açan user id ${olusturulanUser.userID}');
        Navigator.of(context).pop();
        widget.ontap();
      } else {
        setState(() {});
      }
    } on FirebaseAuthException catch (e) {
      Navigator.of(context).pop();
      showDialog(
          context: context,
          builder: (context) {
            return ExceptionDialog(
              errorText: Hatalar.goster(e.code),
              title: "Kullanıcı Oluşturma Hatası!",
            );
          });
    }
  }

  @override
  void dispose() {
    namecontroller.dispose();
    surnamecontroller.dispose();
    passwordcontroller.dispose();
    emailcontroller.dispose();
    telcontroller.dispose();
    super.dispose();
  }

  bool isAccepted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: widget.isSignIn
            ? AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: CupertinoButton(
                    child: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    onPressed: () {
                      widget.ontap();
                    }),
              )
            : const PreferredSize(preferredSize: Size(0, 0), child: SizedBox()),
        resizeToAvoidBottomInset: false,
        backgroundColor: Theme.of(context).colorScheme.background,
        body: SingleChildScrollView(
            child: Column(
          children: [
            SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    Column(
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 20),
                            child: Text(
                              "create_an_acc".tr(),
                              style: Textstyles.getTitleTextStyle(context),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                      ],
                    ),
                    SignUpTextField(
                      errorText: null,
                      controller: namecontroller,
                      icon: EvaIcons.person_outline,
                      hintText: "name".tr(),
                      obscuretext: false,
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    SignUpTextField(
                      errorText: null,
                      controller: surnamecontroller,
                      icon: EvaIcons.person_outline,
                      hintText: "surname".tr(),
                      obscuretext: false,
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    SignUpTextField(
                      errorText: widget.usermodel.emailHata != ""
                          ? widget.usermodel.emailHata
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
                      errorText: widget.usermodel.telHata != ""
                          ? widget.usermodel.telHata
                          : null,
                      controller: telcontroller,
                      hintText: "telephone".tr(),
                      icon: EvaIcons.phone_outline,
                      obscuretext: false,
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    SignUpTextField(
                      errorText: widget.usermodel.passHata != ""
                          ? widget.usermodel.passHata
                          : null,
                      controller: passwordcontroller,
                      hintText: "password".tr().toString(),
                      icon: EvaIcons.lock_outline,
                      obscuretext: true,
                      showObscureToggle: true,
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(
                          width: 6,
                        ),
                        GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (context) => const ModalBottomSheet(),
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(20)),
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              Theme(
                                data: ThemeData(
                                    unselectedWidgetColor: Colors.grey[200]),
                                child: CupertinoCheckbox(
                                  inactiveColor:
                                      Theme.of(context).colorScheme.secondary,
                                  value: isAccepted,
                                  onChanged: (value) {
                                    setState(() {
                                      isAccepted = value!;
                                    });
                                  },
                                  checkColor: Colors.white,
                                  activeColor: AppColors.primarycolor1,
                                ),
                              ),
                              Text(
                                "i_agree".tr(),
                                style: const TextStyle(
                                    color: AppColors.primarycolor1,
                                    fontFamily: "logofont"),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          "the_contract".tr(),
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontFamily: "logofont"),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    SignButton(
                        text: "create".tr(),
                        onTap: () async {
                          if (isAccepted) {
                            await kayitOl(
                                emailcontroller.text,
                                passwordcontroller.text,
                                namecontroller.text,
                                surnamecontroller.text,
                                telcontroller.text);
                          } else {
                            showDialog(
                                context: context,
                                builder: (context) {
                                  return const ExceptionDialog(
                                    errorText:
                                        "Öncelikle sözleşmeyi kabul etmelisiniz!",
                                    title: "Kullanıcı Oluşturma Hatası!",
                                  );
                                });
                          }
                        }),
                    const SizedBox(
                      height: 50,
                    ),
                  ],
                ))
          ],
        )));
  }
}
