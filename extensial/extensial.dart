
import 'dart:ffi';

import 'package:flutter/material.dart';

extension onWidget on Widget {
  Align ali(Alignment ali) => Align(alignment: ali, child: this,);
  Padding ph(double ph) => Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: ph), child: this,);
  Padding pw(double pw) => Padding(padding: EdgeInsetsGeometry.symmetric(vertical: pw), child: this,);
  GestureDetector onTap(VoidCallback callBack) => GestureDetector(
    child: this,
    onTap: callBack,
  );
}