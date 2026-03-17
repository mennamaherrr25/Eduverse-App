import 'package:flutter/material.dart';

class CustomHorizontalDivider extends StatelessWidget {
  const CustomHorizontalDivider({
    super.key,
    this.indent = 0,
    this.endindent = 0,
  });

  final double indent;
  final double endindent;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      child: Divider(
        thickness: 1,
        color: Colors.grey.shade400,
        endIndent: endindent,
        indent: indent,
      ),
    );
  }
}
