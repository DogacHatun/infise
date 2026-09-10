// import 'package:flutter/material.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:infise_apps/services/inrepo%20services/inrepo_services.dart';
// import 'package:infise_apps/utils/constants/colors.dart';

// class EmailEditingWidget extends ConsumerWidget {
//   final TextEditingController controller;
//   final String? email;

//   const EmailEditingWidget({
//     super.key,
//     required this.controller,
//     required this.email,
//   });

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final emailEditNotifier = ref.watch(emailEditNotifierProvider);

//     String? emailtext = emailEditNotifier.email.toString();
//     bool iswidgetvisible = emailEditNotifier.isEditing;

//     return Column(
//       children: [
//         Column(
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(left: 10, right: 20, top: 7),
//                   child: Text(
//                     "Yollanılacak Email",
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontFamily: "logofont",
//                       color: Theme.of(context).colorScheme.secondary,
//                     ),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(right: 15),
//                   child: Text(
//                     emailtext,
//                     style: TextStyle(
//                       fontFamily: "logofont",
//                       color: Theme.of(context).colorScheme.secondary,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 5),
//               child: Divider(
//                 color: Theme.of(context).colorScheme.secondary,
//               ),
//             ),
//           ],
//         ),
//         Visibility(
//           visible: iswidgetvisible,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 15,
//             ),
//             child: TextFormField(
//               controller: controller,
//               keyboardType: TextInputType.emailAddress,
//               textAlignVertical: TextAlignVertical.center,
//               style: TextStyle(
//                 color: Theme.of(context).colorScheme.secondary,
//                 fontFamily: 'appfont',
//               ),
//               textAlign: TextAlign.start,
//               cursorColor: Theme.of(context).colorScheme.secondary,
//               decoration: InputDecoration(
//                 isDense: true,
//                 focusColor: Theme.of(context).colorScheme.secondary,
//                 enabledBorder: UnderlineInputBorder(
//                   borderSide: BorderSide(
//                     color: Theme.of(context).colorScheme.secondary,
//                   ),
//                 ),
//                 focusedBorder: UnderlineInputBorder(
//                   borderSide: BorderSide(
//                     color: Theme.of(context).colorScheme.secondary,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             Visibility(
//               visible: iswidgetvisible,
//               child: Align(
//                 alignment: Alignment.topRight,
//                 child: TextButton(
//                   onPressed: () {
//                     emailEditNotifier.toggleEditing();
//                     emailEditNotifier.setEmail(controller.text);
//                   },
//                   style: TextButton.styleFrom(
//                     foregroundColor: Theme.of(context).colorScheme.background,
//                     splashFactory: NoSplash.splashFactory,
//                   ),
//                   child: const Text(
//                     "Kaydet",
//                     style: TextStyle(
//                       fontFamily: "logofont",
//                       fontSize: 15,
//                       color: AppColors.primarycolor1,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(
//               width: 120,
//             ),
//             Align(
//               alignment: Alignment.topRight,
//               child: TextButton(
//                 onPressed: () {
//                   emailEditNotifier.toggleEditing();
//                 },
//                 style: TextButton.styleFrom(
//                   foregroundColor: Theme.of(context).colorScheme.background,
//                   splashFactory: NoSplash.splashFactory,
//                 ),
//                 child: const Text(
//                   "Emaili düzenle",
//                   style: TextStyle(
//                     fontFamily: "logofont",
//                     fontSize: 15,
//                     color: AppColors.primarycolor1,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

