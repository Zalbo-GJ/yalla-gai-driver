import 'package:flutter/material.dart';

import '../../../../core/utils/colors.dart';

class HomeDrawerHolder extends StatelessWidget {
  const HomeDrawerHolder({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Container(
        padding: const EdgeInsets.only(left: 10,),
        height: 55,
        width: MediaQuery.sizeOf(context).width,
        margin: const EdgeInsets.only(top: 50,),
        decoration: BoxDecoration(
          color: white.withOpacity(0.8),
        ),
        child: Align(
          alignment: Alignment.centerLeft,
          child: IconButton(
            icon: const Icon(Icons.menu, weight: 5, size: 40, color: black),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
      ),
    );
  }
}
