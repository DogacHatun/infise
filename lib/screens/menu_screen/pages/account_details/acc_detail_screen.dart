import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/menu_screen/pages/account_details/components/detail_widget.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';
import 'package:provider/provider.dart';

class AccDetailPage extends StatelessWidget {
  final BuildContext contextt;
  const AccDetailPage({super.key, required this.contextt});

  @override
  Widget build(BuildContext context) {
    UserViewModel userViewModel = Provider.of<UserViewModel>(contextt);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: CupertinoButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Icon(
                Icons.arrow_back_ios_new,
                color: Theme.of(context).colorScheme.secondary,
              )),
        ),
        body: Column(children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(
                  left: 5, top: 20, right: 40, bottom: 10),
              child: Text(
                "accountdetails".tr(),
                style: const TextStyle(fontFamily: "logofont", fontSize: 35),
              ),
            ),
          ),
          const SizedBox(
            height: 70,
          ),
          Text(
            "profiledetails".tr(),
            style: const TextStyle(fontFamily: "logofont", fontSize: 20),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Divider(
              color: Theme.of(context).colorScheme.secondary,
              thickness: 1,
            ),
          ),
          DetailWidget(
            text: "name".tr(),
            text2: userViewModel.user!.name,
          ),
          DetailWidget(
            text: "surname".tr(),
            text2: userViewModel.user!.surname,
          ),
          DetailWidget(
            text: "telephone".tr(),
            text2: userViewModel.user!.telephone,
          ),
          DetailWidget(
            text: "gmail".tr(),
            text2: userViewModel.user!.email,
          ),
          DetailWidget(
            text: "dateofregistration".tr(),
            text2: userViewModel.user!.createdAt.toString(),
          ),
          DetailWidget(
            ispassword: true,
            text: "password".tr(),
            text2: "a",
          ),
          const SizedBox(
            height: 50,
          ),
          CupertinoButton(
            pressedOpacity: 0.7,
            padding: EdgeInsets.zero,
            onPressed: () {
              showCupertinoModalPopup(
                  context: context,
                  builder: (context) => Container(
                        width: double.infinity,
                        height: 700,
                        decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary,
                            borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(15))),
                      ));
            },
            child: Container(
              decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(15)),
              constraints: const BoxConstraints(maxHeight: 50, maxWidth: 350),
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.edit_document,
                    color: Colors.white,
                    size: 22,
                  ),
                  const SizedBox(
                    width: 3,
                  ),
                  Text(
                    "edit_acc".tr(),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontSize: 16.0,
                      fontFamily: "logofont",
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
        ]),
      ),
    );
  }
}
