import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Gamecard extends StatelessWidget {
  const Gamecard({super.key, this.value, required this.onTap});
  final String? value;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        color: Colors.white,
        child: value == null
            ? null
            : SvgPicture.asset(
                value == 'x'
                    ? 'assets/images/x_image.svg'
                    : 'assets/images/o_image.svg',
              ),
      ),
    );
  }
}
