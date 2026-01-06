
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';

class Scroller extends StatefulWidget {
  const Scroller({
    super.key,
  });

  @override
  State<Scroller> createState() => _ScrollerState();
}
bool isSwitchOn=true;
class _ScrollerState extends State<Scroller> {
  @override
  Widget build(BuildContext context) {
    return Switch(value:isSwitchOn ,
        onChanged: (value) {
          setState(() {
            isSwitchOn=value;
          });
        },);
  }
}