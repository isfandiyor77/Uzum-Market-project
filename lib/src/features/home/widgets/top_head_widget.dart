import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:uzum_market_project/src/features/home/provider/home_provider.dart';

class TopHeadWidget extends StatelessWidget {
  const new({super.key, required this.homeProvider});

  final HomeProvider homeProvider;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          'assets/icons/orange.svg',
          colorFilter: ColorFilter.mode(Colors.orange, BlendMode.srcIn),
        ),
        SizedBox(width: 6),
        Text(
          "Muddatli to'lov",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        SizedBox(width: 16),
        Text(
          homeProvider.categories.isNotEmpty
              ? homeProvider.categories[0]
              : '',
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}
