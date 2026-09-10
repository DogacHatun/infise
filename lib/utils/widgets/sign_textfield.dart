import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class SignUpTextField extends StatefulWidget {
  final TextEditingController controller;
  final IconData icon;
  final bool obscuretext;
  final String hintText;
  final bool showObscureToggle;
  final String? errorText;
  final TextInputType keyboardType;

  const SignUpTextField({
    super.key,
    required this.controller,
    required this.icon,
    required this.obscuretext,
    required this.hintText,
    this.showObscureToggle = false,
    this.keyboardType = TextInputType.text,
    required this.errorText,
  });

  @override
  State<SignUpTextField> createState() => _SignUpTextFieldState();
}

class _SignUpTextFieldState extends State<SignUpTextField> {
  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 20),
      child: TextFormField(
        obscuringCharacter: "*",
        keyboardType: widget.keyboardType,
        obscureText: widget.obscuretext && !isPasswordVisible,
        controller: widget.controller,
        textAlignVertical: TextAlignVertical.center,
        style: TextStyle(
          color: Theme.of(context).colorScheme.secondary,
          fontFamily: 'appfont',
        ),
        textAlign: TextAlign.start,
        cursorColor: Theme.of(context).colorScheme.secondary,
        decoration: InputDecoration(
          isDense: true,
          prefixIcon: Icon(
            widget.icon,
            color: Theme.of(context).colorScheme.tertiary,
            size: 25,
          ),
          suffixIcon: widget.showObscureToggle
              ? GestureDetector(
                  onTap: () {
                    setState(() {
                      isPasswordVisible = !isPasswordVisible;
                    });
                  },
                  child: Icon(
                    isPasswordVisible
                        ? EvaIcons.eye_outline
                        : EvaIcons.eye_off_2_outline,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                )
              : null,
          focusColor: Theme.of(context).colorScheme.secondary,
          errorText: widget.errorText,
          hintText: widget.hintText,
          hintStyle: TextStyle(
            color: Theme.of(context).colorScheme.secondary,
            fontSize: 12,
            fontFamily: "font1",
            fontWeight: FontWeight.bold,
          ),
          enabledBorder: UnderlineInputBorder(
            borderSide:
                BorderSide(color: Theme.of(context).colorScheme.secondary),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide:
                BorderSide(color: Theme.of(context).colorScheme.secondary),
          ),
        ),
      ),
    );
  }
}
