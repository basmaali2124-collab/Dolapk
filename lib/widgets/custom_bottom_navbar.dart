import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomBottomNavbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    double wid = ScreenDimensions.screenWidth / 4;

    return Container(
      height: 50,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(topRight: Radius.circular(8)),
        color: Theme.of(context).primaryColor,
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10, top: 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem(
              context,
              index: 0,
              isSelected: currentIndex == 0,
              icon: Icon(FontAwesomeIcons.house, size: 25),
            ),
            _buildNavItem(
              context,
              index: 1,
              isSelected: currentIndex == 1,
              icon: currentIndex == 1
                  ? SvgPicture.asset(
                      'assets/icons/category-svgrepo-com_1_(1).svg',
                      width: 35,
                    )
                  : SvgPicture.asset(
                      'assets/icons/category_svgrepo_com_1.svg',
                      width: 35,
                    ),
            ),
            _buildNavItem(
              context,
              index: 2,
              isSelected: currentIndex == 2,
              icon: Icon(Icons.favorite_rounded, size: 30),
            ),
            _buildNavItem(
              context,
              index: 3,
              isSelected: currentIndex == 3,
              icon: Icon(Icons.person, size: 30),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context,
      {required int index,
      required bool isSelected,
      required Widget icon}) {
    return Container(
      decoration: BoxDecoration(
        color: isSelected
            ? Theme.of(context).scaffoldBackgroundColor
            : Theme.of(context).primaryColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(8),
          bottomRight: Radius.circular(8),
        ),
      ),
      child: IconButton(
        hoverColor: Colors.transparent,
        onPressed: () => onTap(index),
        icon: icon,
        color: isSelected ? Theme.of(context).primaryColor : Colors.white,
      ),
    );
  }
}
