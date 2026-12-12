import 'package:flutter/material.dart';

class OverflowDemo extends StatelessWidget {
  const OverflowDemo({super.key});

  @override
  Widget build(BuildContext context) {
    const longText =
        'This is a very long text that does not fit on one line of the screen. ';

    // BROKEN: no Expanded, so the Row overflows
    return Row(
      children: [
        const Icon(Icons.info),
                Expanded(child: Text(longText * 3)),
      ],
    );
  }
}