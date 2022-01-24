import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../utils/images.dart';

class BlackLogo extends StatelessWidget {
  const BlackLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: SvgPicture.asset(
        height: 66,
        width: 29,
        yallaGaiBlackLogo,
        fit: BoxFit.contain,
      ),
    );
  }
}
