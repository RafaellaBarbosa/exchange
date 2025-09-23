import 'package:currency_converter/utils/colors.dart';
import 'package:currency_converter/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HeaderComponent extends StatelessWidget implements PreferredSizeWidget {
  const HeaderComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      title: SvgPicture.asset(
        AppImages.logo,
        height: 32,
        semanticsLabel: "Logo do aplicativo de conversão de moedas",
      ),
      backgroundColor: AppColors.gray400,
      elevation: 0,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(90);
}
