import 'package:flutter/material.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.hintText,
    this.obscureText = false,
    this.validato,
    required this.controller,
  });
  final String hintText;
  final bool obscureText;
  final String? Function(String?)? validato;
  final TextEditingController controller;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late bool _obscureText;
  @override
  void initState() {
    _obscureText = widget.obscureText;
    super.initState();
  }

  void _togglePassword() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,

      cursorHeight: 15,
      cursorColor: Colors.black,
      validator: (v) {
        
            if(v==null ||v.isEmpty){
              return 'please Fill${widget.hintText}';
            }
            null;
      },
      obscureText: _obscureText,
      decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.white),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.white),
        ),
        hintText: widget.hintText,
        suffixIcon: widget.obscureText
            ? GestureDetector(
                onTap: _togglePassword,
                child: Icon(Icons.remove_red_eye_outlined),
              )
            : null,

        hintStyle: TextStyle(color: Colors.black54),
        fillColor: Colors.white,
        filled: true,
      ),
    );
  }
}
